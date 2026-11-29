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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "AbFile"
import "FileTableMapping"
import "TableMappingInterface"
import "HashMap"
import "ModDomHelper"
import "Node"
import "Document"

public class FileDomDataModel : JObject
{
public:
   AbFile file;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   FileDomDataModel jinit_FileDomDataModel_1(AbFile file)
   {
      jinit_JObject_0();
      {
        this.file = file;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        JObject tableMappingInterface;
        HashMap hashMap;
        tableMappingInterface = ((JObject)((FileTableMapping { }).jinit_FileTableMapping_1(this.file)));
        hashMap = ((HashMap)((void * (*)(void *))JR_method(tableMappingInterface, "toHashMap"))(tableMappingInterface));
        return ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, JR_lit("file"), hashMap);
   }
};


void FileDomDataModel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


