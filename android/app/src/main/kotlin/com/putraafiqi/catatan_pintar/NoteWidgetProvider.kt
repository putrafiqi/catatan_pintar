package com.putraafiqi.catatan_pintar

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray

class NoteWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_layout)

            val intentAdd = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                data = Uri.parse("catatanpintar://app/notes/new") 
            }
            val pendingIntentAdd = PendingIntent.getActivity(
                context,
                99,
                intentAdd,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.btn_add_note, pendingIntentAdd)

            val notesJsonString = widgetData.getString("recent_notes", "[]")

            try {
                val jsonArray = JSONArray(notesJsonString)
                val rowIds = arrayOf(R.id.row_note_1, R.id.row_note_2, R.id.row_note_3)
                val titleIds = arrayOf(R.id.title_note_1, R.id.title_note_2, R.id.title_note_3)
                val contentIds = arrayOf(R.id.content_note_1, R.id.content_note_2, R.id.content_note_3)

                for (i in 0 until 3) {
                    if (i < jsonArray.length()) {
                        val note = jsonArray.getJSONObject(i)
                        val noteId = note.getString("id")

                        views.setViewVisibility(rowIds[i], View.VISIBLE)
                        views.setTextViewText(titleIds[i], note.getString("title"))
                        views.setTextViewText(contentIds[i], note.getString("content"))

                        val intent = Intent(context, MainActivity::class.java).apply {
                            action = Intent.ACTION_VIEW
                            data = Uri.parse("catatanpintar://app/notes/$noteId") 
                        }
                        
                        val pendingIntent = PendingIntent.getActivity(
                            context,
                            i,
                            intent,
                            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                        )
                        views.setOnClickPendingIntent(rowIds[i], pendingIntent)

                    } else {
                        views.setViewVisibility(rowIds[i], View.GONE)
                    }
                }
            } catch (e: Exception) {
                e.printStackTrace()
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}