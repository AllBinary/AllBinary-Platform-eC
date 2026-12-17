/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSLayerFormFactory"
import "LogUtil"
import "ScrollSelectionForm"
import "ABCustomItem"
import "RTSScrollSelectionFormFactory"
import "CommonStrings"
import "ItemArraySingletonFactoryInterface"
import "RTSLayer"

public class AdvancedRTSLayerFormFactory : RTSLayerFormFactory
{
public:
   LogUtil logUtil;
   ScrollSelectionForm scrollSelectionForm;

   void jfields_AdvancedRTSLayerFormFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AdvancedRTSLayerFormFactory jinit_AdvancedRTSLayerFormFactory_2(JString label, JObject itemArrayFactoryInterface)
   {
      jinit_RTSLayerFormFactory_0();
      jfields_AdvancedRTSLayerFormFactory();
      {
        ScrollSelectionForm scrollSelectionForm;
        scrollSelectionForm = ScrollSelectionForm_getNullScrollSelectionForm();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ABCustomItem * items;
            items = (void *)(((ABCustomItem *)((void * (*)(void *))JR_method(itemArrayFactoryInterface, "getItems"))(itemArrayFactoryInterface)));
            scrollSelectionForm = RTSScrollSelectionFormFactory_getInstance2(label, (void *)(items));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.scrollSelectionForm = scrollSelectionForm;
      }
      return this;
   }
   virtual ScrollSelectionForm getInstance1(RTSLayer rtsLayer)
   {
        return this.scrollSelectionForm;
   }
};


void AdvancedRTSLayerFormFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


