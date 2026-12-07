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
// package tags.generic.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StoreValidationTransformTag"
import "UserRoleData"
import "GLOBALS2"
import "AbResponseHandler"
import "JspTagException"

public class UserTag : StoreValidationTransformTag
{
public:
   JString role;
   UserTag jinit_UserTag_0()
   {
      jinit_StoreValidationTransformTag_0();
      {
      }
      return this;
   }
   virtual void setRole(JString value)
   {
      HashMap jtemp1;
        this.role = value;
        jtemp1 = this.getPropertiesHashMap();
        jtemp1.put((UserRoleData_jclinit(), UserRoleData_NAME), this.role);
   }
   virtual int doStartTag()
   {
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
      JString jtemp9;
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.getCommand() != null) {
                jtemp2 = this.getCommand();
                if (jtemp2.compareTo(JR_concat(JR_ofString((GLOBALS2_jclinit(), GLOBALS2_EDIT)), JR_ofString((GLOBALS2_jclinit(), GLOBALS2_EDIT)))) == 0) {
                    this.setName(JR_lit("Edit Session Validation User View - i.e. User Profile Edit"));
                    this.setObjectFile(JR_lit("views.generic.user.EditValidationView"));
                }
                jtemp3 = this.getCommand();
                if (jtemp3.compareTo((GLOBALS2_jclinit(), GLOBALS2_NEW)) == 0) {
                    this.setName(JR_lit("New User View"));
                    this.setObjectFile(JR_lit("views.generic.user.NewUserView"));
                } else if (jtemp4.compareTo(this.commonStrings.INSERT) == 0) {
                    this.setName(JR_lit("Add Validation User View"));
                    this.setObjectFile(JR_lit("views.generic.user.AddValidationUserView"));
                } else if (jtemp5.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEW)) == 0) {
                    this.setName(JR_lit("Validation User View"));
                    this.setObjectFile(JR_lit("views.generic.user.ViewValidationUserView"));
                } else if (jtemp6.compareTo((GLOBALS2_jclinit(), GLOBALS2_EDIT)) == 0) {
                    this.setName(JR_lit("Validation User View"));
                    this.setObjectFile(JR_lit("views.generic.user.EditValidationUserView"));
                } else if (jtemp7.compareTo(this.commonStrings.UPDATE) == 0) {
                    this.setName(JR_lit("Update Validation User View"));
                    this.setObjectFile(JR_lit("views.generic.user.UpdateValidationUserView"));
                } else if (jtemp8.compareTo(this.commonStrings.DELETE) == 0) {
                    this.setName(JR_lit("Delete Validation User View"));
                    this.setObjectFile(JR_lit("views.generic.user.DeleteValidationUserView"));
                } else if (jtemp9.compareTo((GLOBALS2_jclinit(), GLOBALS2_BACKUP)) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp10.compareTo((GLOBALS2_jclinit(), GLOBALS2_RESTORE)) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp11.compareTo(this.commonStrings.DROP) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else if (jtemp12.compareTo(this.commonStrings.CREATE) == 0) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("View not implemented")));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Such View Command: ")), JR_ofObject(this.getCommand()))));
                }
                { int jreturnValue = StoreValidationTransformTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Command Null")));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (StoreValidationTransformTag_jclinit(), StoreValidationTransformTag_SKIP_BODY);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void UserTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


