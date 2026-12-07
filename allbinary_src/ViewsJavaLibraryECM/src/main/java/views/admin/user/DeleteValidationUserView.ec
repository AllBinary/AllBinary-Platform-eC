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
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "UserEntityFactory"
import "StringMaker"
import "Document"
import "Node"

public class DeleteValidationUserView : UserView
{
public:
   LogUtil logUtil;
   JString userName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || UserView::jimplements(jname);
   }

   void jfields_DeleteValidationUserView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DeleteValidationUserView jinit_DeleteValidationUserView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      RequestParams jtemp2;
      UserName jtemp3;
      LogConfigTypeFactory jtemp4;
      {
        HttpServletRequest httpServletRequest;
        HashMap hashMap;
        jinit_UserView_1(transformInfoInterface);
        jfields_DeleteValidationUserView();
        jtemp1 = this.getPageContext();
        httpServletRequest = ((HttpServletRequest)(jtemp1.getRequest()));
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
        hashMap = jtemp2.toHashMap();
        jtemp3 = (UserName { }).jinit_UserName_1(hashMap);
        this.userName = jtemp3.get_();
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("User Name: ")), JR_ofString(this.userName)), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
      UserName jtemp5;
      UserEntity jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp5 = UserName_getInstance();
            if (jtemp5.isValid_1(this.userName) == true) {
                jtemp6 = UserEntityFactory_getInstance();
                this.user = jtemp6.getUser(this.userName);
                if (this.user == null) {
                    { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
                }
            } else {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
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
      UserName jtemp8;
      UserEntity jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = UserName_getInstance();
            if (jtemp8.isValid_1(this.userName) == true) {
                jtemp9 = UserEntityFactory_getInstance();
                this.user = jtemp9.getUser(this.userName);
                if (this.user == null) {
                    stringBuffer.append(JR_lit("User does not exist.<br />"));
                }
            } else {
                stringBuffer.append(JR_lit("User Name is not valid.<br />"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEWERROR)) {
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


void DeleteValidationUserView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


