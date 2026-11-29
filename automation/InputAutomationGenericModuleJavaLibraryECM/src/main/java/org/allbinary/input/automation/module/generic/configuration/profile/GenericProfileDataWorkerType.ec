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
// package org.allbinary.input.automation.module.generic.configuration.profile
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GenericProfileDataWorkerTypeInterface"
import "StdUtil"
import "HashMap"
import "SavedCaptureGenericProfileDataWorkerType"
import "InputImageType"
import "ModDomHelper"
import "GenericProfileDataWorkerData"
import "Node"
import "Document"
import "DomNodeHelper"

public class GenericProfileDataWorkerType : JObject
{
public:
   JString name;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GenericProfileDataWorkerTypeInterface") || JObject::jimplements(jname);
   }
   GenericProfileDataWorkerType jinit_GenericProfileDataWorkerType_1(JString name)
   {
      jinit_JObject_0();
      {
        this.setName(name);
        (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_hashMap).put(this.getName(), this);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        node = ModDomHelper_createTextNode(document, (GenericProfileDataWorkerData_jclinit(), GenericProfileDataWorkerData_NAME), this.name);
        return node;
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_lit("GenericProfileDataWorkerType: ")), JR_ofString(this.getName()));
   }
};

HashMap GenericProfileDataWorkerType_hashMap;
GenericProfileDataWorkerType GenericProfileDataWorkerType_SAVED_CAPTURE;
GenericProfileDataWorkerType GenericProfileDataWorkerType_SCREEN_CAPTURE;
GenericProfileDataWorkerType GenericProfileDataWorkerType_COMPARISON;
GenericProfileDataWorkerType GenericProfileDataWorkerType_MOTION;

void GenericProfileDataWorkerType_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   GenericProfileDataWorkerType_hashMap = jtemp1.createHashMap();
   
   GenericProfileDataWorkerType_SAVED_CAPTURE = (SavedCaptureGenericProfileDataWorkerType_jclinit(), SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURE);
   
   GenericProfileDataWorkerType_SCREEN_CAPTURE = (GenericProfileDataWorkerType { }).jinit_GenericProfileDataWorkerType_1(JR_concat(JR_ofString(JR_lit("Screen ")), JR_ofString((InputImageType_jclinit(), InputImageType_CAPTURE).getName())));
   
   GenericProfileDataWorkerType_COMPARISON = (GenericProfileDataWorkerType { }).jinit_GenericProfileDataWorkerType_1((InputImageType_jclinit(), InputImageType_COMPARISON).getName());
   
   GenericProfileDataWorkerType_MOTION = (GenericProfileDataWorkerType { }).jinit_GenericProfileDataWorkerType_1((InputImageType_jclinit(), InputImageType_MOTION).getName());
}

GenericProfileDataWorkerType GenericProfileDataWorkerType_getInstance1(Node node)
{
        JString name;
        name = DomNodeHelper_getTextNodeValue_1(node);
        return ((GenericProfileDataWorkerType)((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_hashMap).get_(name)));
}


