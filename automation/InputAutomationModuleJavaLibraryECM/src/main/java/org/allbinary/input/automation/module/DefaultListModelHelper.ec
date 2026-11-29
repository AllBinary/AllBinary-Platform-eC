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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DefaultListModel"
import "BasicArrayList"
import "BasicArrayListD"
import "ListModel"

public class DefaultListModelHelper : JObject
{
public:
   DefaultListModel defaultListModel;
   BasicArrayList vector;
   DefaultListModelHelper jinit_DefaultListModelHelper_0()
   {
      jinit_JObject_0();
      {
        this.vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.defaultListModel = (DefaultListModel { }).jinit_DefaultListModel_0();
      }
      return this;
   }
   virtual void initDefaultModelList()
   {
        int size;
        this.defaultListModel = (DefaultListModel { }).jinit_DefaultListModel_0();
        size = this.vector.size();
        { int index; for (index = 0; index < size; index++) {
            JString moduleName;
            moduleName = ((JString)(this.vector.get_(index)));
            this.defaultListModel.addElement(moduleName);
        } }
   }
   virtual ListModel getListModel()
   {
        return ((ListModel)(this.defaultListModel));
   }
   virtual void add(JString string)
   {
        this.vector.add(string);
   }
   virtual void remove(JString string)
   {
        this.vector.remove(string);
   }
};


void DefaultListModelHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


