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
import "TransformInterface"
import "BasicArrayList"
import "TransformDocumentInterface"
import "Directory"
import "TransformDocumentFactory"
import "AbFile"
import "TransformInfoInterface"
import "Node"
import "FileDomDataModel"
import "Document"
import "XmlDocumentHelper"

public class DirectoryDataModel : JObject
{
public:
   BasicArrayList fileBasicArrayList;
   JObject transformDocumentInterface;
   int NO_TYPE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || JObject::jimplements(jname);
   }

   void jfields_DirectoryDataModel()
   {
    this.NO_TYPE = 0;
   }
   DirectoryDataModel jinit_DirectoryDataModel_1(AbFile file)
   {
      Directory jtemp1;
      jinit_JObject_0();
      jfields_DirectoryDataModel();
      {
        jtemp1 = Directory_getInstance();
        this.fileBasicArrayList = jtemp1.search_1(file);
        this.transformDocumentInterface = ((JObject)(TransformDocumentFactory_getInstance()));
      }
      return this;
   }
   virtual int getTypeId()
   {
        return this.NO_TYPE;
   }
   virtual JObject getTransformInfoInterface()
   {
        return null;
   }
   virtual void setTransformDocumentInterface(JObject transformDocumentInterface)
   {
        this.transformDocumentInterface = transformDocumentInterface;
   }
   virtual JObject getTransformDocumentInterface()
   {
        return this.transformDocumentInterface;
   }
   virtual Node toXmlNode(Document document)
   {
      FileDomDataModel jtemp2;
        Node dirNode;
        int size;
        AbFile nextFile;
        Node fileNode;
        dirNode = document.createElement(JR_lit("dir"));
        size = this.fileBasicArrayList.size();
        nextFile = null;
        fileNode = null;
        { int index; for (index = 0; index < size; index++) {
            nextFile = ((AbFile)(this.fileBasicArrayList.get_(index)));
            jtemp2 = (FileDomDataModel { }).jinit_FileDomDataModel_1(nextFile);
            fileNode = jtemp2.toXmlNode(document);
            dirNode.appendChild(fileNode);
        } }
        return dirNode;
   }
   virtual Document toXmlDoc()
   {
      JObject jtemp3;
        jtemp3 = this.getTransformDocumentInterface();
        return ((Document)((void * (*)(void *))JR_method(jtemp3, "getDoc"))(jtemp3));
   }
   virtual JString view()
   {
      JObject jtemp4;
      Node jtemp5;
      JObject jtemp6;
      JObject jtemp7;
        Node node;
        jtemp4 = this.getTransformDocumentInterface();
        node = this.toXmlNode(((Document)((void * (*)(void *))JR_method(jtemp4, "getDoc"))(jtemp4)));
        jtemp6 = this.getTransformDocumentInterface();
        jtemp5 = ((Node)((void * (*)(void *))JR_method(jtemp6, "getBaseNode"))(jtemp6));
        jtemp5.appendChild(node);
        jtemp7 = this.getTransformDocumentInterface();
        return XmlDocumentHelper_toString1(((Document)((void * (*)(void *))JR_method(jtemp7, "getDoc"))(jtemp7)));
   }
};


void DirectoryDataModel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


