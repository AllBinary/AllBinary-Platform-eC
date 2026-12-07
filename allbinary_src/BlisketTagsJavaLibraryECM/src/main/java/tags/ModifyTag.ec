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
import "HelperTag"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TagHelperFactoryInterface"
import "Method"
import "LicensingException"
import "HttpServletRequest"
import "StringMaker"
import "CommonStrings"
import "AbResponseHandler"
import "JspTagException"

public class ModifyTag : HelperTag
{
public:
   LogUtil logUtil;

   void jfields_ModifyTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ModifyTag jinit_ModifyTag_1(JObject tagHelperFactoryInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HelperTag_1(tagHelperFactoryInterface);
        jfields_ModifyTag();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual JString insert()
   {
      JObject jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            jtemp2 = this.getHelper();
            helperClass = JR_getClass(jtemp2);
            method = helperClass.getMethod(JR_lit("insert"), null);
            result = ((JString)(method.invoke(this.getHelper(), null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to insert");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString delete_()
   {
      JObject jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            jtemp4 = this.getHelper();
            helperClass = JR_getClass(jtemp4);
            method = helperClass.getMethod(this.commonStrings.delete_, null);
            result = ((JString)(method.invoke(this.getHelper(), null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to delete");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString update()
   {
      JObject jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            jtemp6 = this.getHelper();
            helperClass = JR_getClass(jtemp6);
            method = helperClass.getMethod(JR_lit("update"), null);
            result = ((JString)(method.invoke(this.getHelper(), null)));
            { JString jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to update");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp17;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.JSPTAG)) {
                HttpServletRequest request;
                StringMaker stringBuffer;
                request = ((HttpServletRequest)(this.pageContext.getRequest()));
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Command: "));
                stringBuffer.append(this.getCommand());
                stringBuffer.append(JR_lit(" Request URI: "));
                stringBuffer.append(request.getRequestURI());
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
            }
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.JSPTAG)) {
            }
            if (this.getCommand() != null) {
                CommonStrings commonStrings;
                this.setHelper();
                commonStrings = CommonStrings_getInstance();
                jtemp10 = this.getCommand();
                if (jtemp10.compareTo(commonStrings.INSERT) == 0) {
                    JString output;
                    output = this.insert();
                    jtemp17 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.JSPTAGEXTRAOUTPUT)) {
                        
                        this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                    }
                } else if (jtemp11.compareTo(commonStrings.DELETE) == 0) {
                    JString output;
                    output = this.delete_();
                    jtemp15 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.JSPTAGEXTRAOUTPUT)) {
                        
                        this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                    }
                } else if (jtemp12.compareTo(commonStrings.UPDATE) == 0) {
                    JString output;
                    output = this.update();
                    jtemp13 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.JSPTAGEXTRAOUTPUT)) {
                        
                        this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                    }
                }
            }
            { int jreturnValue = this.EVAL_BODY_INCLUDE; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught4;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (HelperTag_jclinit(), HelperTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (HelperTag_jclinit(), HelperTag_SKIP_BODY);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void ModifyTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


