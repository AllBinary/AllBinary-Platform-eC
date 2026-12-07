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
import "UsersView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoHttpInterface"
import "UserRoleData"
import "UserRoleB"
import "UserRole"
import "UserEntityFactory"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"
import "Node"

public class UsersValidationView : UsersView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || UsersView::jimplements(jname);
   }

   void jfields_UsersValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UsersValidationView jinit_UsersValidationView_1(JObject transformInfoInterface)
   {
      HashMap jtemp1;
      UserEntity jtemp2;
      {
        JObject httpTransformInfoInterface;
        JString role;
        UserRole userRole;
        jinit_UsersView_1(transformInfoInterface);
        jfields_UsersValidationView();
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        jtemp1 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
        role = ((JString)(jtemp1.get_((UserRoleData_jclinit(), UserRoleData_NAME).toString())));
        userRole = UserRoleB_getRole(role);
        jtemp2 = UserEntityFactory_getInstance();
        this.userVector = jtemp2.getUsersWithRole(userRole);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.userVector.size() > 0) {
                { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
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
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { JString jreturnValue = JR_lit("No Users"); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEWERROR)) {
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
        return UsersView::getTransformInfoInterface();
   }
};


void UsersValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


