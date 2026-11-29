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
import "AppUrlGlobals"
import "UrlGlobalsInterface"

public class URLGLOBALS : JObject
{
public:

   URLGLOBALS jinit_URLGLOBALS_0()
   {
      jinit_JObject_0();
      return this;
   }
};

UrlGlobalsInterface URLGLOBALS_urlGlobalsInterface;

void URLGLOBALS_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   URLGLOBALS_urlGlobalsInterface = (AppUrlGlobals_jclinit(), AppUrlGlobals_NULL_APP_URL_GLOBALS);
}

void URLGLOBALS_init(UrlGlobalsInterface urlGlobalsInterface)
{
        URLGLOBALS_urlGlobalsInterface = urlGlobalsInterface;
}

bool URLGLOBALS_isTestingMode()
{
        return (URLGLOBALS_jclinit(), URLGLOBALS_urlGlobalsInterface).isTestingMode();
}

JString URLGLOBALS_getWebappPath()
{
        return (URLGLOBALS_jclinit(), URLGLOBALS_urlGlobalsInterface).getWebappPath();
}

JString URLGLOBALS_getTestHtmlPath()
{
        return (URLGLOBALS_jclinit(), URLGLOBALS_urlGlobalsInterface).getTestHtmlPath();
}

JString URLGLOBALS_getMainPath()
{
        return (URLGLOBALS_jclinit(), URLGLOBALS_urlGlobalsInterface).getMainPath();
}


