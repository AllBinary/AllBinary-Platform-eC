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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "PageContext"
import "URLGLOBALS"
import "AppUrlGlobals"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class CustomLoaderHelper : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   void jfields_CustomLoaderHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CustomLoaderHelper jinit_CustomLoaderHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_JObject_0();
      jfields_CustomLoaderHelper();
      {
      }
      return this;
   }
   CustomLoaderHelper jinit_CustomLoaderHelper_0()
   {
      jinit_JObject_0();
      jfields_CustomLoaderHelper();
      {
      }
      return this;
   }
   virtual JString getWebappPath()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JString jreturnValue = URLGLOBALS_getWebappPath(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setWebappPath(JString path)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            AppUrlGlobals urlGlobals;
            urlGlobals = (AppUrlGlobals { }).jinit_AppUrlGlobals_0();
            urlGlobals.setWebappPath(path);
            URLGLOBALS_init(urlGlobals);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setWebappPath()"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void CustomLoaderHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


