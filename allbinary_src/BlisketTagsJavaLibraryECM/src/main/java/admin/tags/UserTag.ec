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
import "UserHelperFactory"
import "UserRoleData"
import "EntryData"
import "AbResponseHandler"
import "JspTagException"

public class UserTag : TableTag
{
public:
   JString role;
   JString enable;
   UserTag jinit_UserTag_0()
   {
      jinit_TableTag_0();
      {
        this.setTagHelperFactory((UserHelperFactory { }).jinit_UserHelperFactory_0());
        this.setTagRequestHelperFactory((UserHelperFactory { }).jinit_UserHelperFactory_0());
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
   virtual void setEnable(JString value)
   {
      HashMap jtemp2;
      EntryData jtemp3;
        this.enable = value;
        jtemp3 = EntryData_getInstance();
        jtemp2 = this.getPropertiesHashMap();
        jtemp2.put(jtemp3.ENABLE, this.enable);
   }
   virtual int doStartTag()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.isEnabled()) {
                { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
            }
            { int jreturnValue = (TableTag_jclinit(), TableTag_SKIP_BODY); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return (TableTag_jclinit(), TableTag_SKIP_BODY);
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


