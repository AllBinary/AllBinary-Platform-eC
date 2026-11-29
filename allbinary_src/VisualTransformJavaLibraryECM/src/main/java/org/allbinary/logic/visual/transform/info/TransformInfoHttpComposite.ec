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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "TransformInfoHttpInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "WeblisketSession"
import "PageContext"
import "HashMap"

public class TransformInfoHttpComposite : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject transformInfoInterface;

   void jfields_TransformInfoHttpComposite()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransformInfoHttpComposite jinit_TransformInfoHttpComposite_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_TransformInfoHttpComposite();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
        this.transformInfoInterface = ((JObject)(transformInfoInterface));
      }
      return this;
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual WeblisketSession getWeblisketSession()
   {
        return (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(this.getPropertiesHashMap(), this.getPageContext());
   }
   virtual PageContext getPageContext()
   {
        return ((PageContext)((void * (*)(void *))JR_method(this.transformInfoInterface, "getPageContext"))(this.transformInfoInterface));
   }
   virtual HashMap getPropertiesHashMap()
   {
        return ((HashMap)((void * (*)(void *))JR_method(this.transformInfoInterface, "getPropertiesHashMap"))(this.transformInfoInterface));
   }
};


void TransformInfoHttpComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


