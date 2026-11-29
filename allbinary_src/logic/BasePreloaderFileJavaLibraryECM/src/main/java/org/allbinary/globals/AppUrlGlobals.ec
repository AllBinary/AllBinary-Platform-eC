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
import "UrlGlobalsInterface"
import "StringUtil"

//implements
public class AppUrlGlobals : UrlGlobalsInterface
{
public:
   JString path;

   void jfields_AppUrlGlobals()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.path = jtemp1.EMPTY_STRING;
   }

   AppUrlGlobals jinit_AppUrlGlobals_0()
   {
      jinit_UrlGlobalsInterface_0();
      jfields_AppUrlGlobals();
      return this;
   }
   virtual bool isTestingMode()
   {
        return false;
   }
   virtual JString getWebappPath()
   {
        return this.path;
   }
   virtual void setWebappPath(JString path)
   {
        this.path = path;
        if (!(this.path.endsWith(JR_lit("\\")) || this.path.endsWith(JR_lit("/")))) {
            this.path = JR_concat(JR_ofString(this.path), JR_ofString(JR_lit("\\")));
        }
   }
   virtual JString getTestHtmlPath()
   {
      StringUtil jtemp2;
        jtemp2 = StringUtil_getInstance();
        return jtemp2.EMPTY_STRING;
   }
   virtual JString getMainPath()
   {
        return this.path;
   }
};

AppUrlGlobals AppUrlGlobals_NULL_APP_URL_GLOBALS;

void AppUrlGlobals_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AppUrlGlobals_NULL_APP_URL_GLOBALS = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
}


