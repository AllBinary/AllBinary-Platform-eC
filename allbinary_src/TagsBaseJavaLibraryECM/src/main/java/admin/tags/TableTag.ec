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
import "PropertiesTag"
import "LogUtil"
import "TagHelperFactoryInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "BooleanUtil"
import "Method"
import "LicensingException"
import "HttpServletRequest"
import "StringMaker"
import "SqlStrings"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class TableTag : PropertiesTag
{
public:
   LogUtil logUtil;
   JString enabled;
   JObject tagHelperFactoryInterface;
   JObject tagRequestHelperFactoryInterface;
   JObject requestObject;
   Integer current;
   Integer total;

   void jfields_TableTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TableTag jinit_TableTag_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_PropertiesTag_0();
      jfields_TableTag();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual void setIsSelected(JString enabled)
   {
        this.enabled = enabled;
   }
   virtual bool isEnabled()
   {
      StringValidationUtil jtemp2;
      BooleanUtil jtemp3;
        jtemp2 = StringValidationUtil_getInstance();
        if (!jtemp2.isEmpty(this.enabled)) {
            jtemp3 = BooleanUtil_getInstance();
            if (jtemp3.getFromString(this.enabled) || this.enabled.compareTo(JR_lit("on")) == 0) {
                return true;
            }
        }
        return false;
   }
   virtual void setTagHelperFactory(JObject tagHelperFactoryInterface)
   {
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
   }
   virtual JObject getTagHelperFactoryInterface()
   {
        return this.tagHelperFactoryInterface;
   }
   virtual void setTagRequestHelperFactory(JObject tagHelperFactoryInterface)
   {
        this.tagRequestHelperFactoryInterface = tagHelperFactoryInterface;
   }
   virtual JObject getTagRequestHelperFactoryInterface()
   {
        return this.tagRequestHelperFactoryInterface;
   }
   virtual void setCurrent(Integer current)
   {
        this.current = current;
   }
   virtual Integer getCurrent()
   {
        return this.current;
   }
   virtual void setTotal(Integer total)
   {
        this.total = total;
   }
   virtual Integer getTotal()
   {
        return this.total;
   }
   virtual JString drop()
   {
      JObject jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp4 = this.getTagHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp4, "getInstance2"))(jtemp4, this.getPropertiesHashMap(), this.pageContext));
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("drop"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to drop table");
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString create()
   {
      JObject jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp6 = this.getTagHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp6, "getInstance2"))(jtemp6, this.getPropertiesHashMap(), this.pageContext));
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("create"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to create table");
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString restore()
   {
      JObject jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp8 = this.getTagHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp8, "getInstance2"))(jtemp8, this.getPropertiesHashMap(), this.pageContext));
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("restore"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString backup()
   {
      JObject jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JObject anyType;
            JClass addressHelperClass;
            Method method;
            JString result;
            jtemp10 = this.getTagHelperFactoryInterface();
            anyType = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp10, "getInstance2"))(jtemp10, this.getPropertiesHashMap(), this.pageContext));
            addressHelperClass = JR_getClass(anyType);
            method = addressHelperClass.getMethod(JR_lit("backup"), null);
            result = ((JString)(method.invoke(anyType, null)));
            { JString jreturnValue = result; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString insert()
   {
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            helperClass = JR_getClass(this.requestObject);
            method = helperClass.getMethod(JR_lit("insert"), null);
            result = ((JString)(method.invoke(this.requestObject, null)));
            { JString jreturnValue = result; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to insert");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString delete_()
   {
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            helperClass = JR_getClass(this.requestObject);
            method = helperClass.getMethod(this.commonStrings.delete_, null);
            result = ((JString)(method.invoke(this.requestObject, null)));
            { JString jreturnValue = result; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed to delete");
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   virtual JString update()
   {
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JClass helperClass;
            Method method;
            JString result;
            helperClass = JR_getClass(this.requestObject);
            method = helperClass.getMethod(JR_lit("update"), null);
            result = ((JString)(method.invoke(this.requestObject, null)));
            { JString jreturnValue = result; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed to update");
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual int doStartTag()
   {
      LogConfigTypeFactory jtemp15;
      JObject jtemp17;
      LogConfigTypeFactory jtemp18;
      LogConfigTypeFactory jtemp19;
      JObject jtemp21;
      LogConfigTypeFactory jtemp22;
      JString jtemp23;
      JString jtemp24;
      SqlStrings jtemp25;
      JString jtemp26;
      JString jtemp27;
      JString jtemp28;
      SqlStrings jtemp29;
      JObject jtemp30;
      JString jtemp31;
      JString jtemp32;
      SqlStrings jtemp33;
      JString jtemp34;
      JString jtemp35;
      JString jtemp36;
      SqlStrings jtemp37;
      JString jtemp38;
      JString jtemp39;
      JString jtemp40;
      JString jtemp41;
      JString jtemp42;
      JString jtemp43;
      JString jtemp44;
      LogConfigTypeFactory jtemp45;
      LogConfigTypeFactory jtemp47;
      LogConfigTypeFactory jtemp49;
      LogConfigTypeFactory jtemp51;
      LogConfigTypeFactory jtemp53;
      HashMap jtemp55;
      HashMap jtemp56;
      LogConfigTypeFactory jtemp57;
      LogConfigTypeFactory jtemp59;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.JSPTAG)) {
                HttpServletRequest request;
                StringMaker stringBuffer;
                request = ((HttpServletRequest)(this.pageContext.getRequest()));
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("TableTag Helper: "));
                jtemp17 = this.getTagHelperFactoryInterface();
                
                stringBuffer.append(JR_getClass(jtemp17).getName());
                stringBuffer.append(JR_lit(" Request URI: "));
                stringBuffer.append(request.getRequestURI());
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG);
            }
            if (this.getTagRequestHelperFactoryInterface() != null) {
                jtemp19 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.JSPTAG)) {
                    jtemp21 = this.getTagRequestHelperFactoryInterface();
                    
                    this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TableTag RequestHelper: ")), JR_ofString(JR_getClass(jtemp21).getName())), this, this.tagStrings.DO_START_TAG);
                }
            } else {
                jtemp18 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.JSPTAG)) {
                    this.logUtil.putF(JR_lit("TableTag RequestHelper: null"), this, this.tagStrings.DO_START_TAG);
                }
            }
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.JSPTAG)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("TableTag this.getCommand(): ")), JR_ofObject(this.getCommand())), this, this.tagStrings.DO_START_TAG);
            }
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    jtemp25 = SqlStrings_getInstance();
                    jtemp23 = this.getCommand();
                    jtemp24 = this.getCommand();
                    jtemp26 = this.getCommand();
                    jtemp29 = SqlStrings_getInstance();
                    jtemp27 = this.getCommand();
                    jtemp28 = this.getCommand();
                    if (jtemp23.compareTo(this.commonStrings.INSERT) == 0 || jtemp24.compareTo(jtemp25.INSERT_INTO) == 0 || jtemp26.compareTo(this.commonStrings.DELETE) == 0 || jtemp27.compareTo(this.commonStrings.UPDATE) == 0 || jtemp28.compareTo(jtemp29.UPDATE) == 0) {
                        jtemp30 = this.getTagRequestHelperFactoryInterface();
                        this.requestObject = ((JObject)((void * (*)(void *, void *, void *))JR_method(jtemp30, "getInstance2"))(jtemp30, this.getPropertiesHashMap(), this.pageContext));
                    }
                    jtemp33 = SqlStrings_getInstance();
                    jtemp31 = this.getCommand();
                    jtemp32 = this.getCommand();
                    if (jtemp31.compareTo(this.commonStrings.INSERT) == 0 || jtemp32.compareTo(jtemp33.INSERT_INTO) == 0) {
                        this.insert();
                    } else if (jtemp34.compareTo(this.commonStrings.DELETE) == 0) {
                        this.delete_();
                    } else if (jtemp35.compareTo(this.commonStrings.UPDATE) == 0 || jtemp36.compareTo(jtemp37.UPDATE) == 0) {
                        this.update();
                    }
                    jtemp38 = this.getCommand();
                    if (jtemp38.compareTo((GLOBALS2_jclinit(), GLOBALS2_BACKUP)) == 0) {
                        JString output;
                        output = this.backup();
                        jtemp59 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp59.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                        { int jreturnValue = (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY); JR_pop(&jtry8); return jreturnValue; }
                    } else if (jtemp39.compareTo((GLOBALS2_jclinit(), GLOBALS2_RESTORE)) == 0) {
                        JString output;
                        jtemp55 = this.getPropertiesHashMap();
                        jtemp55.put(JR_lit("current"), this.getCurrent());
                        jtemp56 = this.getPropertiesHashMap();
                        jtemp56.put(JR_lit("total"), this.getTotal());
                        output = this.restore();
                        jtemp57 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp57.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                        { int jreturnValue = (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY); JR_pop(&jtry8); return jreturnValue; }
                    } else if (jtemp40.compareTo(this.commonStrings.DROP) == 0) {
                        JString output;
                        output = this.drop();
                        jtemp53 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp53.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                        { int jreturnValue = (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY); JR_pop(&jtry8); return jreturnValue; }
                    } else if (jtemp41.compareTo(this.commonStrings.CREATE) == 0) {
                        JString output;
                        output = this.create();
                        jtemp51 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp51.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                        { int jreturnValue = (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY); JR_pop(&jtry8); return jreturnValue; }
                    } else if (jtemp42.compareTo(this.commonStrings.INSERT) == 0) {
                        JString output;
                        output = this.insert();
                        jtemp49 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp49.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                    } else if (jtemp43.compareTo(this.commonStrings.DELETE) == 0) {
                        JString output;
                        output = this.delete_();
                        jtemp47 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp47.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                    } else if (jtemp44.compareTo(this.commonStrings.UPDATE) == 0) {
                        JString output;
                        output = this.update();
                        jtemp45 = LogConfigTypeFactory_getInstance();
                        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp45.JSPTAGEXTRAOUTPUT)) {
                            
                            this.pageContext.getOut().print(JR_concat(JR_ofString(output), JR_ofString(JR_lit("<br />"))));
                        }
                    }
                }
            }
            { int jreturnValue = (PropertiesTag_jclinit(), PropertiesTag_EVAL_BODY_INCLUDE); JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught8;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY);
            }
            else if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (PropertiesTag_jclinit(), PropertiesTag_SKIP_BODY);
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
};


void TableTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


