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
import "InventoryHelperFactory"
import "InventoryRequestHelperFactory"
import "GLOBALS2"
import "Tag"
import "ParentInventoryTagHelper"
import "AbTagData"
import "StoreFrontData"
import "AbResponseHandler"
import "JspTagException"

public class InventoryTag : TableTag
{
public:
   JString storeName;
   InventoryTag jinit_InventoryTag_0()
   {
      {
        jinit_TableTag_0();
        this.setTagHelperFactory((InventoryHelperFactory { }).jinit_InventoryHelperFactory_0());
        this.setTagRequestHelperFactory((InventoryRequestHelperFactory { }).jinit_InventoryRequestHelperFactory_0());
      }
      return this;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   virtual int doStartTag()
   {
      JString jtemp1;
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      ParentInventoryTagHelper jtemp5;
      HashMap jtemp6;
      HashMap jtemp7;
      StoreFrontData jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    jtemp1 = this.getCommand();
                    jtemp2 = this.getCommand();
                    jtemp3 = this.getCommand();
                    jtemp4 = this.getCommand();
                    if (jtemp1.compareTo((GLOBALS2_jclinit(), GLOBALS2_BACKUP)) != 0 && jtemp2.compareTo((GLOBALS2_jclinit(), GLOBALS2_RESTORE)) != 0 && jtemp3.compareTo(this.commonStrings.CREATE) != 0 && jtemp4.compareTo(this.commonStrings.DROP) != 0) {
                        Tag parentTag;
                        parentTag = this.getParent();
                        jtemp5 = ParentInventoryTagHelper_getInstance();
                        jtemp5.isValid(this, parentTag);
                        jtemp6 = this.getPropertiesHashMap();
                        jtemp6.put((AbTagData_jclinit(), AbTagData_PARENT), parentTag);
                        jtemp8 = StoreFrontData_getInstance();
                        jtemp7 = this.getPropertiesHashMap();
                        jtemp7.put(jtemp8.NAME, this.storeName);
                    }
                    { int jreturnValue = TableTag::doStartTag(); JR_pop(&jtry1); return jreturnValue; }
                }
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


void InventoryTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


