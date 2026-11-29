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
// package org.allbinary.logic.io.file.visitor
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VisitorInterface"
import "CommonStrings"
import "BasicArrayList"
import "PreLogUtil"
import "AbFile"

public class BooleanFileVisitor : JObject
{
public:
   CommonStrings commonStrings;
   BasicArrayList filterStringBasicArrayList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VisitorInterface") || JObject::jimplements(jname);
   }

   void jfields_BooleanFileVisitor()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   BooleanFileVisitor jinit_BooleanFileVisitor_1(BasicArrayList filterStringBasicArrayList)
   {
      BasicArrayList jtemp1;
      jinit_JObject_0();
      jfields_BooleanFileVisitor();
      {
        this.setFilterStringBasicArrayList(filterStringBasicArrayList);
        jtemp1 = this.getFilterStringBasicArrayList();
        PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Filter BasicArrayList: ")), JR_ofString(jtemp1.toString())), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
        return ((JObject)(this.visit_1_AbFile(((AbFile)(anyType)))));
   }
   virtual Boolean visit_1_AbFile(AbFile file)
   {
      JObject jtemp2;
        BasicArrayList list;
        int size;
        JString nextFileFilterString;
        list = this.getFilterStringBasicArrayList();
        size = list.size();
        nextFileFilterString = null;
        { int index; for (index = 0; index < size; index++) {
            nextFileFilterString = ((JString)(list.get_(index)));
            jtemp2 = this.visit_2(file, nextFileFilterString);
            if (jtemp2.booleanValue()) {
                return true;
            }
        } }
        return false;
   }
   virtual BasicArrayList getFilterStringBasicArrayList()
   {
        return this.filterStringBasicArrayList;
   }
   virtual void setFilterStringBasicArrayList(BasicArrayList filterStringBasicArrayList)
   {
        this.filterStringBasicArrayList = filterStringBasicArrayList;
   }
   virtual Boolean visit_2(AbFile file, JString fileNameString)
   {
        return false;
   }
};


void BooleanFileVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


