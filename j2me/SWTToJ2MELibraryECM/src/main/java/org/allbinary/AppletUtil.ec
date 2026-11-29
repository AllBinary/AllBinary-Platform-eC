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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

//import org.allbinary.logic.communication.log.PreLogUtil;
public class AppletUtil : JObject
{
public:
   AppletUtil jinit_AppletUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

bool AppletUtil_applet = false;

void AppletUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void AppletUtil_setApplet()
{
        AppletUtil_applet = true;
}

bool AppletUtil_isAppletLoader(JObject anyType)
{
        return AppletUtil_applet;
}


