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
import "NullParcelable"
import "Parcelable"
import "Context"
import "Command"
import "PendingIntent"

public class NotificationBuilder : JObject
{
public:

   NotificationBuilder jinit_NotificationBuilder_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Parcelable build(Context context, Command command, JString message, Integer integer, PendingIntent pendingIntent)
   {
        return (NullParcelable_jclinit(), NullParcelable_NULL_PARCELABLE);
   }
};

NotificationBuilder NotificationBuilder_NULL_NOTIFICATION_BUILDER;

void NotificationBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NotificationBuilder_NULL_NOTIFICATION_BUILDER = (NotificationBuilder { }).jinit_NotificationBuilder_0();
}


