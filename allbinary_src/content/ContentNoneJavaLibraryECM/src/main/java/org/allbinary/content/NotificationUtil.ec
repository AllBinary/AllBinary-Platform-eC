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
import "Command"

public class NotificationUtil : JObject
{
public:

   NotificationUtil jinit_NotificationUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void notify(Command command, JString resource, JString message)
   {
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


