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
// package admin.tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTagSupport"
import "LogUtil"
import "HashMap"
import "CustomLoaderHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class CustomLoaderTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString command;
   JString webappPath;
   HashMap propertiesHashMap;

   void jfields_CustomLoaderTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CustomLoaderTag jinit_CustomLoaderTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_CustomLoaderTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setWebappPath(JString value)
   {
        this.webappPath = value;
   }
   void setCustomLoaderWebappPath()
   {
      CustomLoaderHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            JClass * methodParams;
            JObject * methodArgs;
            Method setMethod;
            jtemp1 = (CustomLoaderHelperFactory { }).jinit_CustomLoaderHelperFactory_0();
            anyType = jtemp1.getInstance2(this.propertiesHashMap, this.pageContext);
            helperClass = JR_getClass(anyType);
            methodParams = ((JClass *) JR_arrayOfRef(1, JR_getClass(this.webappPath)));
            methodArgs = ((JObject *) JR_arrayOfRef(1, this.webappPath));
            setMethod = helperClass.getMethod(JR_lit("setWebappPath"), (void *)(methodParams));
            setMethod.invoke(anyType, (void *)(methodArgs));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setCustomLoaderWebappPath()"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp3;
      StdUtil jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPTAG)) {
                this.logUtil.putF(this.commonStrings.START, this, this.tagStrings.DO_START_TAG);
            }
            if (this.command != null) {
                jtemp4 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp4.createHashMap();
                if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_SET)) == 0) {
                    this.setCustomLoaderWebappPath();
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void CustomLoaderTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


