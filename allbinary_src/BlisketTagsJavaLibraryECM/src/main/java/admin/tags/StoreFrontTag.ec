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
import "StoreFrontHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StdUtil"
import "StoreFrontData"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class StoreFrontTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString command;
   JString storeName;
   HashMap propertiesHashMap;

   void jfields_StoreFrontTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreFrontTag jinit_StoreFrontTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_StoreFrontTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   JString getCurrentLocation()
   {
      StoreFrontHelperFactory jtemp1;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            Method method;
            JString result;
            jtemp1 = (StoreFrontHelperFactory { }).jinit_StoreFrontHelperFactory_0();
            anyType = jtemp1.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("getCurrentLocation"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to retrieve current location");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getCurrentLocation()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   JString getCurrentHomeLocation()
   {
      StoreFrontHelperFactory jtemp4;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            Method method;
            JString result;
            jtemp4 = (StoreFrontHelperFactory { }).jinit_StoreFrontHelperFactory_0();
            anyType = jtemp4.getInstance2(this.propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("getCurrentHomeLocation"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to retrieve current home location");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getCurrentHomeLocation()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int doStartTag()
   {
      StdUtil jtemp7;
      StoreFrontData jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            if (this.command != null) {
                jtemp7 = StdUtil_getInstance();
                this.propertiesHashMap = jtemp7.createHashMap();
                jtemp8 = StoreFrontData_getInstance();
                this.propertiesHashMap.put(jtemp8.NAME, this.storeName);
                if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_GETCURRENTLOCATION)) == 0) {
                    
                    this.pageContext.getOut().print(this.getCurrentLocation());
                } else if (this.command.compareTo((GLOBALS2_jclinit(), GLOBALS2_GETCURRENTHOMELOCATION)) == 0) {
                    
                    this.pageContext.getOut().print(this.getCurrentHomeLocation());
                }
            }
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void StoreFrontTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


