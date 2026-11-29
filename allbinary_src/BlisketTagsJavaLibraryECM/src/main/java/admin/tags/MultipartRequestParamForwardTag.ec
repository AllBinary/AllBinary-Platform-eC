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
import "CustomTagSupport"
import "BasicArrayList"
import "HelperTag"
import "ParentInventoryTagHelper"
import "StdUtil"
import "HashMap"
import "AbTagData"
import "MultipartRequestParamForwardHelper"
import "Tag"
import "AbResponseHandler"
import "LicensingException"
import "JspTagException"

public class MultipartRequestParamForwardTag : CustomTagSupport
{
public:
   JString page;
   JString command;
   BasicArrayList paramVector;

   MultipartRequestParamForwardTag jinit_MultipartRequestParamForwardTag_0()
   {
      jinit_CustomTagSupport_0();
      return this;
   }
   virtual void setPage(JString page)
   {
        this.page = page;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual void setParamVector(BasicArrayList paramVector)
   {
        this.paramVector = paramVector;
   }
   virtual int doStartTag()
   {
      ParentInventoryTagHelper jtemp1;
      StdUtil jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            HelperTag parentTag;
            HashMap hashMap;
            MultipartRequestParamForwardHelper multipartRequestParamForwardHelper;
            parentTag = ((HelperTag)(this.getParent()));
            jtemp1 = ParentInventoryTagHelper_getInstance();
            jtemp1.isValid(this, parentTag);
            jtemp2 = StdUtil_getInstance();
            hashMap = jtemp2.createHashMap();
            hashMap.put((AbTagData_jclinit(), AbTagData_PARENT), parentTag);
            multipartRequestParamForwardHelper = (MultipartRequestParamForwardHelper { }).jinit_MultipartRequestParamForwardHelper_5(parentTag, this.page, this.command, this.paramVector, this.pageContext);
            multipartRequestParamForwardHelper.forward();
            { int jreturnValue = Tag_SKIP_BODY; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            AbResponseHandler_sendJspTagLicensingRedirect(this.pageContext, e);
            return Tag_SKIP_BODY;
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            AbResponseHandler_sendJspTagRedirect(this.pageContext, e);
            return Tag_SKIP_BODY;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void MultipartRequestParamForwardTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


