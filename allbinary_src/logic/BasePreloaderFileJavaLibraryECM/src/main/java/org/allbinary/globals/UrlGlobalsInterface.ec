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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"

public class UrlGlobalsInterface : JObject
{
public:

   UrlGlobalsInterface jinit_UrlGlobalsInterface_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getMainPath()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual JString getTestHtmlPath()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual JString getWebappPath()
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return jtemp3.EMPTY_STRING;
   }
   virtual bool isTestingMode()
   {
        return false;
   }
};


void UrlGlobalsInterface_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


