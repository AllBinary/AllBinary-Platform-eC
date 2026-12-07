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
// package views.generic.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoInterface"
import "UserName"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEntityFactory"
import "StringMaker"
import "Document"
import "Node"

public class EditValidationView : UserView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || UserView::jimplements(jname);
   }

   void jfields_EditValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EditValidationView jinit_EditValidationView_1(JObject transformInfoInterface)
   {
      {
        jinit_UserView_1(transformInfoInterface);
        jfields_EditValidationView();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      UserName jtemp1;
      WeblisketSession jtemp2;
      LogConfigTypeFactory jtemp3;
      UserEntity jtemp4;
      WeblisketSession jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = this.getWeblisketSession();
            jtemp1 = UserName_getInstance();
            if (jtemp1.isValid_1(jtemp2.getUserName()) == false) {
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                    this.logUtil.putF(JR_lit("Failed to validate username"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp5 = this.getWeblisketSession();
            jtemp4 = UserEntityFactory_getInstance();
            this.user = jtemp4.getUser(jtemp5.getUserName());
            if (this.user == null) {
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
                    this.logUtil.putF(JR_lit("User does not exist"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)) == false) {
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                    this.logUtil.putF(JR_lit("User exists but is invalid - Probably manually modified"), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      UserName jtemp9;
      WeblisketSession jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp10 = this.getWeblisketSession();
            jtemp9 = UserName_getInstance();
            if (jtemp9.isValid_1(jtemp10.getUserName()) == false) {
                jtemp11 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEW)) {
                    this.logUtil.putF(JR_lit("Failed to validate username"), this, JR_lit("validationInfo()"));
                }
                stringBuffer.append(JR_lit("Session User Name is not valid - Your session data has been logged!"));
            }
            if (this.user == null) {
                jtemp12 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                    this.logUtil.putF(JR_lit("User does not exist"), this, this.commonStrings.IS_VALID);
                }
                stringBuffer.append(JR_lit("User profile does not exist - Your session data has been logged!"));
            }
            if (((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)) == false) {
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEW)) {
                    this.logUtil.putF(JR_lit("User exists but is invalid - Probably manually modified"), this, this.commonStrings.IS_VALID);
                }
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.user, "validationInfo"))(this.user)));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JObject getTransformInfoInterface()
   {
        return UserView::getTransformInfoInterface();
   }
};


void EditValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


