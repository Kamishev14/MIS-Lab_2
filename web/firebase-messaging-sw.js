importScripts('https://www.gstatic.com/firebasejs/10.7.1/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.7.1/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "AIzaSyDO7zEnGKMbA9yic8BH9X8bV64M4xthAvM",
  authDomain: "meal-application-project.firebaseapp.com",
  projectId: "meal-application-project",
  storageBucket: "meal-application-project.firebasestorage.app",
  messagingSenderId: "1013698084884",
  appId: "1:1013698084884:web:d8e7e6dcbf3e17cdb62701"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage(function(payload) {
  self.registration.showNotification(
    payload.notification.title,
    {
      body: payload.notification.body,
    }
  );
});
