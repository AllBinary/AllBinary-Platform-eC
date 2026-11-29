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
import "LogUtil"
import "ResourceUtil"
import "Context"
import "NotificationManager"
import "NotificationBuilder"
import "AndroidInfoFactory"
import "NotificationBuilderAPI23"
import "CommandUriAction"
import "Intent"
import "PendingIntent"
import "CommonStrings"
import "Command"

public class NotificationUtil : JObject
{
public:
   LogUtil logUtil;
   NotificationManager notificationManager;
   NotificationBuilder notificationBuilder;

   void jfields_NotificationUtil()
   {
      ResourceUtil jtemp2;
    this.logUtil = LogUtil_getInstance();
    jtemp2 = ResourceUtil_getInstance();
    
    this.notificationManager = ((NotificationManager)(jtemp2.getContext().getSystemService(Context_NOTIFICATION_SERVICE)));
   }
   NotificationUtil jinit_NotificationUtil_0()
   {
      AndroidInfoFactory jtemp3;
      jinit_JObject_0();
      jfields_NotificationUtil();
      {
        int SDK_VERSION;
        jtemp3 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp3.getVersion();
        if (SDK_VERSION > 22) {
            this.notificationBuilder = (NotificationBuilderAPI23 { }).jinit_NotificationBuilderAPI23_0();
        } else {
            this.notificationBuilder = (NotificationBuilder_jclinit(), NotificationBuilder_NULL_NOTIFICATION_BUILDER);
        }
      }
      return this;
   }
   virtual void notify(Command command, JString resource, JString message)
   {
      ResourceUtil jtemp4;
      CommandUriAction jtemp5;
      ResourceUtil jtemp6;
      AndroidInfoFactory jtemp7;
        Context context;
        Intent intent;
        Integer integer;
        int FLAG_IMMUTABLE;
        int SDK_VERSION;
        PendingIntent pendingIntent;
        jtemp4 = ResourceUtil_getInstance();
        context = jtemp4.getContext();
        jtemp5 = CommandUriAction_getInstance();
        intent = jtemp5.getIntent(command);
        jtemp6 = ResourceUtil_getInstance();
        integer = jtemp6.getResourceId(resource);
        FLAG_IMMUTABLE = 1 << 26;
        jtemp7 = AndroidInfoFactory_getInstance();
        SDK_VERSION = jtemp7.getVersion();
        pendingIntent = PendingIntent_getActivity(context, 0, intent, (SDK_VERSION > 22 ? FLAG_IMMUTABLE : 0));
        if (this.notificationBuilder == null) {
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.NOT_IMPLEMENTED);
            return;
        }
        this.notificationBuilder.build(context, command, message, integer, pendingIntent);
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


