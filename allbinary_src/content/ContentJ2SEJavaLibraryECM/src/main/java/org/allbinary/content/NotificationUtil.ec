/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.content
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceUtil"
import "Context"
import "NotificationManager"
import "CommandUriAction"
import "Intent"
import "Notification"
import "PendingIntent"
import "TsUtil"
import "Command"

public class NotificationUtil : JObject
{
public:
   NotificationManager notificationManager;

   void jfields_NotificationUtil()
   {
      ResourceUtil jtemp2;
    jtemp2 = ResourceUtil_getInstance();
    
    this.notificationManager = ((NotificationManager)(jtemp2.getContext().getSystemService(Context_NOTIFICATION_SERVICE)));
   }

   NotificationUtil jinit_NotificationUtil_0()
   {
      jinit_JObject_0();
      jfields_NotificationUtil();
      return this;
   }
   virtual void notify(Command command, JString resource, JString message)
   {
      ResourceUtil jtemp3;
      CommandUriAction jtemp4;
      ResourceUtil jtemp5;
      TsUtil jtemp6;
        Context context;
        Intent intent;
        Integer integer;
        Notification notification;
        PendingIntent pendingIntent;
        jtemp3 = ResourceUtil_getInstance();
        context = jtemp3.getContext();
        jtemp4 = CommandUriAction_getInstance();
        intent = jtemp4.getIntent(command);
        jtemp5 = ResourceUtil_getInstance();
        integer = jtemp5.getResourceId(resource);
        notification = (Notification { }).jinit_Notification_3(integer.intValue(), message, JR_currentTimeMillis());
        pendingIntent = PendingIntent_getActivity(context, 0, intent, 0);
        notification.setLatestEventInfo(context, command.getLabel(), message, pendingIntent);
        jtemp6 = TsUtil_getInstance();
        this.notificationManager.notify(jtemp6.hashCode1(command), notification);
   }
};

NotificationUtil NotificationUtil_SINGLETON;

void NotificationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NotificationUtil_SINGLETON = (NotificationUtil { }).jinit_NotificationUtil_0();
}

NotificationUtil NotificationUtil_getInstance()
{
        return (NotificationUtil_jclinit(), NotificationUtil_SINGLETON);
}


