package com.personal.dailylistreminder

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.speech.RecognizerIntent
import java.util.*

class VoiceCommandReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == "com.personal.dailylistreminder.ADD_REMINDER") {
            val spokenText = intent.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS)
            if (!spokenText.isNullOrEmpty()) {
                val reminderText = spokenText[0]
                
                // Add to database
                val database = ReminderDatabase.getDatabase(context)
                val reminder = Reminder(text = reminderText)
                
                // Since this is in a receiver, we need to use a different approach
                // You might want to use a service or insert directly
                // For now, we'll send an intent to MainActivity
                val mainIntent = Intent(context, MainActivity::class.java).apply {
                    putExtra("add_reminder", reminderText)
                    flags = Intent.FLAG_ACTIVITY_NEW_TASK
                }
                context.startActivity(mainIntent)
            }
        }
    }
}
