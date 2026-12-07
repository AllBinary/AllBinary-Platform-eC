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
import "TransformInfoTag"
import "LogUtil"
import "ViewHelperFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TagHelperFactoryInterface"
import "StringMaker"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

public class TransformTag : TransformInfoTag
{
public:
   LogUtil logUtil;

   void jfields_TransformTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformTag jinit_TransformTag_0()
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_TransformInfoTag_1((ViewHelperFactory { }).jinit_ViewHelperFactory_0());
        jfields_TransformTag();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   TransformTag jinit_TransformTag_1(JObject tagHelperFactoryInterface)
   {
      LogConfigTypeFactory jtemp2;
      {
        jinit_TransformInfoTag_1(tagHelperFactoryInterface);
        jfields_TransformTag();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual JString view()
   {
      JObject jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString result;
            jtemp5 = this.getHelper();
            
            
            result = ((JString)(JR_getClass(jtemp5).getMethod(JR_lit("view"), null).invoke(this.getHelper(), null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.JSPTAGERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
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
      LogConfigTypeFactory jtemp7;
      HashMap jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAG)) {
                jtemp8 = this.getPropertiesHashMap();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating with: \n")), JR_ofString(jtemp8.toString())), this, this.tagStrings.DO_START_TAG);
            }
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.JSPTAG)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("ViewTag Start For: "));
                stringBuffer.append(this.getName());
                stringBuffer.append(JR_lit("\nViewFile: "));
                stringBuffer.append(this.getObjectFile());
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
            }
            this.setHelper();
            
            this.pageContext.getOut().print(this.view());
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.JSPTAG)) {
                this.logUtil.putF(JR_lit("Tag End"), this, this.tagStrings.DO_START_TAG);
            }
            { int jreturnValue = (TransformInfoTag_jclinit(), TransformInfoTag_SKIP_BODY); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TransformInfoTag_jclinit(), TransformInfoTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TransformInfoTag_jclinit(), TransformInfoTag_SKIP_BODY);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void TransformTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


