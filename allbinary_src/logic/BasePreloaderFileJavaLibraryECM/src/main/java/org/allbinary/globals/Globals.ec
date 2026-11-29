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
import "LogUtil"
import "CommonStrings"
import "AppUrlGlobals"
import "URLGLOBALS"
import "WebappClassLoaderInfo"
import "StringMaker"
import "StringValidationUtil"
import "CommonSeps"

public class Globals : JObject
{
public:
   LogUtil logUtil;

   void jfields_Globals()
   {
    this.logUtil = LogUtil_getInstance();
   }
   Globals jinit_Globals_0()
   {
      jinit_JObject_0();
      jfields_Globals();
      {
      }
      return this;
   }
   virtual void init(ClassLoader classLoader, JString pathString)
   {
      CommonSeps jtemp2;
      CommonSeps jtemp3;
      CommonSeps jtemp4;
        CommonStrings commonStrings;
        AppUrlGlobals appUrlGlobals;
        StringMaker stringBuffer;
        StringValidationUtil stringValidationUtil;
        commonStrings = CommonStrings_getInstance();
        appUrlGlobals = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
        appUrlGlobals.setWebappPath(pathString);
        URLGLOBALS_init(appUrlGlobals);
        WebappClassLoaderInfo_setLoader(classLoader);
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Setting Up AllBinary System Configuration Args: "));
        stringBuffer.append(pathString);
        stringBuffer.append(JR_lit(" ClassLoader: "));
        
        stringBuffer.append(JR_getClass(classLoader).getName());
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.INIT);
        stringValidationUtil = StringValidationUtil_getInstance();
        if (stringValidationUtil.isEmpty(pathString)) {
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(JR_lit("No Path Provided. Using Process Path: "));
            stringBuffer.append(pathString);
            jtemp2 = CommonSeps_getInstance();
            stringBuffer.append(jtemp2.SPACE);
            jtemp3 = CommonSeps_getInstance();
            stringBuffer.append(jtemp3.EQUALS);
            jtemp4 = CommonSeps_getInstance();
            stringBuffer.append(jtemp4.SPACE);
            stringBuffer.append(URLGLOBALS_getWebappPath());
            this.logUtil.putF(stringBuffer.toString(), this, commonStrings.INIT);
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(JR_lit("Webapp Path Set To: "));
        stringBuffer.append(URLGLOBALS_getWebappPath());
        this.logUtil.putF(stringBuffer.toString(), this, commonStrings.INIT);
   }
};

Globals Globals_instance;

void Globals_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Globals_instance = (Globals { }).jinit_Globals_0();
}

Globals Globals_getInstance()
{
        return (Globals_jclinit(), Globals_instance);
}


