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
import "HttpStoreComponentView"
import "ValidationComponentInterface"
import "LogUtil"
import "UserInterface"
import "NewUserFactory"
import "TransformInfoInterface"
import "UserEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"
import "ValidationOnlyTempUtil"

public class AddValidationUserView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JObject user;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_AddValidationUserView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AddValidationUserView jinit_AddValidationUserView_1(JObject transformInfoInterface)
   {
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_AddValidationUserView();
        this.user = NewUserFactory_getInstance1(transformInfoInterface);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      UserEntity jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = UserEntityFactory_getInstance();
            if (jtemp1.getUser(((JString)((void * (*)(void *))JR_method(this.user, "getUserName"))(this.user))) != null) {
                jtemp2 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                    this.logUtil.putF(JR_lit("User already in existance."), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            if (((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)) == false) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEWERROR)) {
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
      UserEntity jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = UserEntityFactory_getInstance();
            if (jtemp4.getUser(((JString)((void * (*)(void *))JR_method(this.user, "getUserName"))(this.user))) != null) {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                    this.logUtil.putF(JR_lit("User already exists"), this, JR_lit("validationInfo()"));
                }
                stringBuffer.append(JR_lit("The User Name you selected is already in use.<br/>  Please select another User Name.<br />"));
            }
            if (((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)) == false) {
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.user, "validationInfo"))(this.user)));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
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
   virtual JString view()
   {
      ValidationOnlyTempUtil jtemp7;
        jtemp7 = ValidationOnlyTempUtil_getInstance();
        return jtemp7.view(this);
   }
   virtual JObject getTransformInfoInterface()
   {
        return HttpStoreComponentView::getTransformInfoInterface();
   }
};


void AddValidationUserView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


