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
import "DomNodeInterface"
import "TransformInfoInterface"
import "ModDomHelper"
import "TransformInfoData"
import "Node"
import "Document"

public class TransformInfoInterfaceView : JObject
{
public:
   JObject transformInfoInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   TransformInfoInterfaceView jinit_TransformInfoInterfaceView_1(JObject transformInfoInterface)
   {
      jinit_JObject_0();
      {
        this.transformInfoInterface = transformInfoInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      TransformInfoData jtemp1;
        jtemp1 = TransformInfoData_getInstance();
        return ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, jtemp1.NAME, ((HashMap)((void * (*)(void *))JR_method(this.transformInfoInterface, "toHashMap"))(this.transformInfoInterface)));
   }
};


void TransformInfoInterfaceView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


