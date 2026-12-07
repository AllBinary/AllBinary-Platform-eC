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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformTag"
import "LogUtil"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

public class XmlValidationTransformTag : TransformTag
{
public:
   LogUtil logUtil;

   void jfields_XmlValidationTransformTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   XmlValidationTransformTag jinit_XmlValidationTransformTag_0()
   {
      jinit_TransformTag_0();
      jfields_XmlValidationTransformTag();
      {
      }
      return this;
   }
   bool isValid()
   {
      JObject jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass helperClass;
            Method method;
            Boolean result;
            jtemp1 = this.getHelper();
            helperClass = JR_getClass(jtemp1);
            method = helperClass.getMethod(this.commonStrings.IS_VALID, null);
            result = ((Boolean)(method.invoke(this.getHelper(), null)));
            { bool jreturnValue = result.booleanValue(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e);
            }
            JR_throw(e);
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
            this.setHelper();
            if (this.isValid()) {
                TransformTag::doStartTag();
                { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry2); return jreturnValue; }
            } else {
                TransformTag::doStartTag();
                { int jreturnValue = this.SKIP_BODY; JR_pop(&jtry2); return jreturnValue; }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TransformTag_jclinit(), TransformTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TransformTag_jclinit(), TransformTag_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void XmlValidationTransformTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


