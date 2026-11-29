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
import "NotificationBuilder"
import "Builder"
import "Notification"
import "Parcelable"
import "Context"
import "Command"
import "PendingIntent"

public class NotificationBuilderAPI23 : NotificationBuilder
{
public:

   NotificationBuilderAPI23 jinit_NotificationBuilderAPI23_0()
   {
      jinit_NotificationBuilder_0();
      return this;
   }
   virtual Parcelable build(Context context, Command command, JString message, Integer integer, PendingIntent pendingIntent)
   {
      Builder jtemp7;
        Notification notification;
        jtemp7 = (Builder { }).jinit_Builder_1(context);
        
        
        
        
        
        
        notification = jtemp7.setSmallIcon(integer.intValue()).setTicker(message).setWhen(JR_currentTimeMillis()).setContentTitle(command.getLabel()).setContentText(message).setContentIntent(pendingIntent).build();
        return notification;
   }
};


void NotificationBuilderAPI23_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


