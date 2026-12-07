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
import "ValidatedViewHelperFactory"
import "Method"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "HttpServletRequest"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

public class ValidationTransformTag : TransformTag
{
public:
   LogUtil logUtil;
   JString xslFile;
   bool logic;

   void jfields_ValidationTransformTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ValidationTransformTag jinit_ValidationTransformTag_0()
   {
      {
        jinit_TransformTag_1((ValidatedViewHelperFactory { }).jinit_ValidatedViewHelperFactory_0());
        jfields_ValidationTransformTag();
        this.logic = true;
      }
      return this;
   }
   virtual void setXsl(JString value)
   {
        this.xslFile = value;
        this.setTemplateFile(this.xslFile);
   }
   virtual void setLogic(bool logic)
   {
        this.logic = logic;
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
   JString validationInfo()
   {
      JObject jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp3 = this.getHelper();
            addressHelperClass = JR_getClass(jtemp3);
            method = addressHelperClass.getMethod(JR_lit("validationInfo"), null);
            result = ((JString)(method.invoke(this.getHelper(), null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("validationInfo()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.JSPTAG)) {
                StringMaker stringBuffer;
                HttpServletRequest request;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                request = ((HttpServletRequest)(this.pageContext.getRequest()));
                stringBuffer.append(JR_lit("ValidationViewTag Start For: "));
                stringBuffer.append(this.getName());
                stringBuffer.append(JR_lit("\nView FIle: "));
                stringBuffer.append(this.getObjectFile());
                stringBuffer.append(JR_lit("\nRequest URI: "));
                stringBuffer.append(request.getRequestURI());
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            if (this.isValid()) {
                TransformTag::doStartTag();
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.JSPTAG)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("View File: "));
                    stringBuffer.append(this.getObjectFile());
                    stringBuffer.append(JR_lit("\nLogic includes body if true="));
                    stringBuffer.appendboolean(this.logic);
                    this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic) {
                    { int jreturnValue = (TransformTag_jclinit(), TransformTag_EVAL_BODY_INCLUDE); JR_pop(&jtry3); return jreturnValue; }
                } else {
                    { int jreturnValue = (TransformTag_jclinit(), TransformTag_SKIP_BODY); JR_pop(&jtry3); return jreturnValue; }
                }
            } else {
                
                this.pageContext.getOut().print(this.validationInfo());
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAG)) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("View File: "));
                    stringBuffer.append(this.getObjectFile());
                    stringBuffer.append(JR_lit("\nisValid()=false"));
                    stringBuffer.append(JR_lit("\nLogic skips body if true="));
                    stringBuffer.appendboolean(this.logic);
                    this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
                }
                if (this.logic) {
                    { int jreturnValue = (TransformTag_jclinit(), TransformTag_SKIP_BODY); JR_pop(&jtry3); return jreturnValue; }
                } else {
                    { int jreturnValue = (TransformTag_jclinit(), TransformTag_EVAL_BODY_INCLUDE); JR_pop(&jtry3); return jreturnValue; }
                }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TransformTag_jclinit(), TransformTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TransformTag_jclinit(), TransformTag_SKIP_BODY);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int doEndTag()
   {
      LogConfigTypeFactory jtemp9;
        jtemp9 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.JSPTAG)) {
            this.logUtil.putF(JR_lit("Tag Ended"), this, JR_lit("doEndTag"));
        }
        this.logic = true;
        return TransformTag::doEndTag();
   }
};


void ValidationTransformTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


