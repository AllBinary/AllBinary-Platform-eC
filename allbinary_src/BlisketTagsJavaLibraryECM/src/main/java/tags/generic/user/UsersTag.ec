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

public class UsersTag : StoreValidationTransformTag
{
public:
   JString role;
   UsersTag jinit_UsersTag_0()
   {
      jinit_StoreValidationTransformTag_0();
      {
      }
      return this;
   }
   virtual void setRole(JString value)
   {
        this.role = value;
   }
   virtual int doStartTag()
   {
      HashMap jtemp1;
      JString jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.setName(JR_lit("Generic Users View"));
            this.setObjectFile(JR_lit("views.generic.user.UsersValidationView"));
            if (this.getCommand() != null) {
                jtemp1 = this.getPropertiesHashMap();
                jtemp1.put((UserRoleData_jclinit(), UserRoleData_NAME), this.role);
                jtemp2 = this.getCommand();
                if (jtemp2.compareTo((GLOBALS2_jclinit(), GLOBALS2_VIEW)) == 0) {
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


void UsersTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


