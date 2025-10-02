package com.personal.dailylistreminder

import android.app.Application
import androidx.lifecycle.*
import kotlinx.coroutines.launch

class ReminderViewModel(application: Application) : AndroidViewModel(application) {
    private val database = ReminderDatabase.getDatabase(application)
    private val dao = database.reminderDao()
    
    val allReminders = dao.getAllReminders().asLiveData()
    
    fun addReminder(text: String) {
        viewModelScope.launch {
            val reminder = Reminder(text = text)
            dao.insertReminder(reminder)
        }
    }
    
    fun toggleReminder(id: String) {
        viewModelScope.launch {
            val reminder = dao.getReminderById(id)
            reminder?.let {
                dao.updateReminder(it.copy(isDone = !it.isDone))
            }
        }
    }
    
    fun deleteReminder(id: String) {
        viewModelScope.launch {
            dao.deleteReminderById(id)
        }
    }
}

class ReminderViewModelFactory(private val application: Application) : ViewModelProvider.Factory {
    override fun <T : ViewModel> create(modelClass: Class<T>): T {
        if (modelClass.isAssignableFrom(ReminderViewModel::class.java)) {
            @Suppress("UNCHECKED_CAST")
            return ReminderViewModel(application) as T
        }
        throw IllegalArgumentException("Unknown ViewModel class")
    }
}
