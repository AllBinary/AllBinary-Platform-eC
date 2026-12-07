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
import "TableTag"
import "LogUtil"
import "StaticPagesHelperFactory"
import "StaticPagesRequestHelperFactory"
import "Method"
import "LicensingException"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "SearchData"
import "TransformInfoData"
import "AbResponseHandler"
import "JspTagException"

public class StaticPagesTag : TableTag
{
public:
   LogUtil logUtil;
   JString xslFile;

   void jfields_StaticPagesTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StaticPagesTag jinit_StaticPagesTag_0()
   {
      jinit_TableTag_0();
      jfields_StaticPagesTag();
      {
        this.setTagHelperFactory((StaticPagesHelperFactory { }).jinit_StaticPagesHelperFactory_0());
        this.setTagRequestHelperFactory((StaticPagesRequestHelperFactory { }).jinit_StaticPagesRequestHelperFactory_0());
      }
      return this;
   }
   virtual void setXsl(JString value)
   {
        this.xslFile = value;
   }
   virtual JString generateStaticPages()
   {
      StaticPagesRequestHelperFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            JString result;
            jtemp1 = (StaticPagesRequestHelperFactory { }).jinit_StaticPagesRequestHelperFactory_0();
            anyType = jtemp1.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            helperClass = JR_getClass(anyType);
            method = helperClass.getMethod(JR_lit("generateStaticPages"), null);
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
            error = JR_lit("Failed to generate staticpages table");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateStaticPages()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString makePublic()
   {
      StaticPagesRequestHelperFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            JClass helperClass;
            Method method;
            JString result;
            jtemp3 = (StaticPagesRequestHelperFactory { }).jinit_StaticPagesRequestHelperFactory_0();
            anyType = jtemp3.getInstance2(this.getPropertiesHashMap(), this.pageContext);
            helperClass = JR_getClass(anyType);
            method = helperClass.getMethod(JR_lit("makePublic"), null);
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
            error = JR_lit("Failed to makePublic");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("makePublic()"), e);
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
      JString jtemp5;
      JString jtemp6;
      LogConfigTypeFactory jtemp7;
      HashMap jtemp9;
      TransformInfoData jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    jtemp5 = this.getCommand();
                    if (jtemp5.compareTo((SearchData_jclinit(), SearchData_GENERATESTATICPAGES)) == 0) {
                        JString output;
                        jtemp10 = TransformInfoData_getInstance();
                        jtemp9 = this.getPropertiesHashMap();
                        jtemp9.put(jtemp10.TEMPLATEFILENAME, this.xslFile);
                        output = this.generateStaticPages();
                        jtemp11 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(output);
                        }
                    } else if (jtemp6.compareTo((SearchData_jclinit(), SearchData_MAKEPUBLIC)) == 0) {
                        JString output;
                        output = this.makePublic();
                        jtemp7 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(output);
                        }
                    } else {
                        { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry3); return jreturnValue; }
                    }
                }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void StaticPagesTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


