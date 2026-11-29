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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "StdUtil"
import "HashMap"
import "UrlGlobalsData"
import "URLGLOBALS"
import "ModDomHelper"
import "Node"
import "Document"

public class UrlGlobalsView : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   UrlGlobalsView jinit_UrlGlobalsView_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StdUtil jtemp1;
        HashMap hashMap;
        Node node;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((UrlGlobalsData_jclinit(), UrlGlobalsData_WEBAPPPATH), (_jclinit(), _URLGLOBALS).getWebappPath());
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (UrlGlobalsData_jclinit(), UrlGlobalsData_NAME), hashMap);
        return node;
   }
};


void UrlGlobalsView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


