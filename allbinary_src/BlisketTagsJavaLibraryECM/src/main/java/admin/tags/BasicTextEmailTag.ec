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
import "StdUtil"
import "HashMap"
import "BasicTextEmailHelperFactory"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbResponseHandler"
import "JspTagException"

public class BasicTextEmailTag : CustomTagSupport
{
public:
   LogUtil logUtil;
   JString subject;
   JString body;

   void jfields_BasicTextEmailTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicTextEmailTag jinit_BasicTextEmailTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_BasicTextEmailTag();
      {
      }
      return this;
   }
   virtual void setSubject(JString value)
   {
        this.subject = value;
   }
   virtual void setBody(JString value)
   {
        this.body = value;
   }
   virtual JString send()
   {
      StdUtil jtemp1;
      BasicTextEmailHelperFactory jtemp2;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HashMap propertiesHashMap;
            JObject anyType;
            Method method;
            jtemp1 = StdUtil_getInstance();
            propertiesHashMap = jtemp1.createHashMap();
            propertiesHashMap.put(JR_lit("Subject"), this.subject);
            propertiesHashMap.put(JR_lit("Body"), this.body);
            jtemp2 = (BasicTextEmailHelperFactory { }).jinit_BasicTextEmailHelperFactory_0();
            anyType = jtemp2.getInstance2(propertiesHashMap, this.pageContext);
            
            method = JR_getClass(anyType).getMethod(JR_lit("send"), null);
            method.invoke(anyType, null);
            { JString jreturnValue = JR_lit("Email Sent"); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to Send Email.");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("send()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int doStartTag()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            
            this.pageContext.getOut().print(this.send());
            { int jreturnValue = (CustomTagSupport_jclinit(), CustomTagSupport_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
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


void BasicTextEmailTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


