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
// package org.allbinary.business.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryView"
import "TransformInterface"
import "CategoryInterface"
import "TransformDocumentInterface"
import "TransformInfoInterface"
import "DomDocumentHelper"
import "Document"

public class CategoryComponent : CategoryView
{
public:
   int NO_TYPE;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || CategoryView::jimplements(jname);
   }

   void jfields_CategoryComponent()
   {
    this.NO_TYPE = 0;
   }
   CategoryComponent jinit_CategoryComponent_1(JObject categoryInterface)
   {
      {
        jinit_CategoryView_1(categoryInterface);
        jfields_CategoryComponent();
      }
      return this;
   }
   virtual int getTypeId()
   {
        return this.NO_TYPE;
   }
   virtual JObject getTransformDocumentInterface()
   {
        return null;
   }
   virtual JObject getTransformInfoInterface()
   {
        return null;
   }
   virtual void setTransformDocumentInterface(JObject viewDocumentInterface)
   {
   }
   virtual Document toXmlDoc()
   {
      CategoryView jtemp1;
        Document document;
        document = DomDocumentHelper_create_0();
        jtemp1 = (CategoryView { }).jinit_CategoryView_1(this.getCategoryInterface());
        document.appendChild(jtemp1.toXmlNode(document));
        return document;
   }
   virtual JString view()
   {
        return null;
   }
};


void CategoryComponent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


