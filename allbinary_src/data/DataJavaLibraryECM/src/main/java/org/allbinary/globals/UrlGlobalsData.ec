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

public class UrlGlobalsData : JObject
{
public:
   UrlGlobalsData jinit_UrlGlobalsData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString UrlGlobalsData_NAME;
JString UrlGlobalsData_WEBAPPPATH;
JString UrlGlobalsData_TESTINGMODE;
JString UrlGlobalsData_TESTINGHTMLPATH;
JString UrlGlobalsData_MAINPATH;

void UrlGlobalsData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UrlGlobalsData_NAME = JR_lit("URLGLOBALS_NAME");
   
   UrlGlobalsData_WEBAPPPATH = JR_lit("URLGLOBALS_WEBAPPPATH");
   
   UrlGlobalsData_TESTINGMODE = JR_lit("URLGLOBALS_TESTINGMODE");
   
   UrlGlobalsData_TESTINGHTMLPATH = JR_lit("URLGLOBALS_TESTINGHTMLPATH");
   
   UrlGlobalsData_MAINPATH = JR_lit("URLGLOBALS_MAINPATH");
}


