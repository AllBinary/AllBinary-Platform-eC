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
// package org.allbinary.business.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "TableMappingInterface"
import "StringUtil"
import "HashMap"
import "EntryData"
import "UserData"
import "ModDomHelper"
import "Node"
import "Document"

public class UserDomNode : JObject
{
public:
   JObject dataMappingInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   UserDomNode jinit_UserDomNode_1(JObject dataMappingInterface)
   {
      jinit_JObject_0();
      {
        this.dataMappingInterface = dataMappingInterface;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      StringUtil jtemp1;
      EntryData jtemp2;
      EntryData jtemp3;
        JString EMPTY_STRING;
        HashMap hashMap;
        jtemp1 = StringUtil_getInstance();
        EMPTY_STRING = jtemp1.EMPTY_STRING;
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.dataMappingInterface, "toHashMap"))(this.dataMappingInterface));
        jtemp2 = EntryData_getInstance();
        hashMap.put(jtemp2.LASTMODIFIED, EMPTY_STRING);
        jtemp3 = EntryData_getInstance();
        hashMap.put(jtemp3.ENCRYPTION, EMPTY_STRING);
        hashMap.put((UserData_jclinit(), UserData_PASSWORD), EMPTY_STRING);
        return ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (UserData_jclinit(), UserData_NAME), hashMap);
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual JString view()
   {
        return null;
   }
};


void UserDomNode_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


