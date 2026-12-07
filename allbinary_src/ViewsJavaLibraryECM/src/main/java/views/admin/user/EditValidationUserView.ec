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
// package views.admin.user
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
import "HttpServletRequest"
import "RequestParams"
import "HashMap"
import "UserName"
import "TransformInfoInterface"
import "UserEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class EditValidationUserView : UserView
{
public:
   LogUtil logUtil;
   JString userName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || UserView::jimplements(jname);
   }

   void jfields_EditValidationUserView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EditValidationUserView jinit_EditValidationUserView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      RequestParams jtemp2;
      UserName jtemp3;
      {
        HttpServletRequest httpServletRequest;
        HashMap hashMap;
        jinit_UserView_1(transformInfoInterface);
        jfields_EditValidationUserView();
        jtemp1 = this.getPageContext();
        httpServletRequest = ((HttpServletRequest)(jtemp1.getRequest()));
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
        hashMap = jtemp2.toHashMap();
        jtemp3 = (UserName { }).jinit_UserName_1(hashMap);
        this.userName = jtemp3.get_();
      }
      return this;
   }
   virtual Boolean isValid()
   {
      UserName jtemp4;
      UserEntity jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp4 = UserName_getInstance();
            if (jtemp4.isValid_1(this.userName) == true) {
                jtemp5 = UserEntityFactory_getInstance();
                this.user = jtemp5.getUser(this.userName);
                if (this.user == null) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            } else {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = ((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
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
      UserName jtemp7;
      LogConfigTypeFactory jtemp8;
      UserEntity jtemp9;
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = UserName_getInstance();
            if (jtemp7.isValid_1(this.userName) == true) {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                    this.logUtil.putF(JR_lit("User Name is valid"), this, JR_lit("validationInfo()"));
                }
                jtemp9 = UserEntityFactory_getInstance();
                this.user = jtemp9.getUser(this.userName);
                if (this.user == null) {
                    stringBuffer.append(JR_lit("User does not exist.<br />"));
                    { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
                }
            } else {
                stringBuffer.append(JR_lit("User Name is not valid.<br />"));
                { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            }
            if (((Boolean)((void * (*)(void *))JR_method(this.user, "isValid"))(this.user)) == false) {
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEW)) {
                    this.logUtil.putF(JR_lit("User exists but is invalid - Probably manually modified"), this, JR_lit("validationInfo()"));
                }
                stringBuffer.append(JR_lit("User data is not valid - Please call administrator.<br />"));
                stringBuffer.append(((JString)((void * (*)(void *))JR_method(this.user, "validationInfo"))(this.user)));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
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


void EditValidationUserView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


