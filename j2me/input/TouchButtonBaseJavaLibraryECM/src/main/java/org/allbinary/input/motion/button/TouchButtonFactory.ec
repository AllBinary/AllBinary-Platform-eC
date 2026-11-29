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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListUtil"
import "BasicArrayList"

public class TouchButtonFactory : JObject
{
public:
   BasicArrayList LIST;
   BasicArrayList list;
   BasicArrayList savedList;
   bool saved;

   void jfields_TouchButtonFactory()
   {
      BasicArrayListUtil jtemp1;
    jtemp1 = BasicArrayListUtil_getInstance();
    this.LIST = jtemp1.getImmutableInstance();
    this.list = this.LIST;
    this.savedList = this.LIST;
    this.saved = false;
   }
   TouchButtonFactory jinit_TouchButtonFactory_0()
   {
      jinit_JObject_0();
      jfields_TouchButtonFactory();
      {
      }
      return this;
   }
   virtual void defaultList()
   {
        this.list = this.LIST;
        this.toggle(false, this.LIST);
   }
   virtual void toggle(bool save, BasicArrayList list)
   {
      BasicArrayListUtil jtemp2;
        jtemp2 = BasicArrayListUtil_getInstance();
        if (list != jtemp2.getImmutableInstance()) {
            this.savedList = list;
            if (!this.saved) {
                this.list = this.savedList;
            }
        } else {
            if (save) {
                if (!this.saved) {
                    this.saved = true;
                    this.savedList = this.list;
                    this.list = this.LIST;
                } else {
                }
            } else {
                this.list = this.savedList;
                this.saved = false;
            }
        }
   }
   virtual void setList(BasicArrayList list)
   {
        if (list == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Null List")));
        }
        this.list = list;
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

TouchButtonFactory TouchButtonFactory_SINGLETON;

void TouchButtonFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchButtonFactory_SINGLETON = (TouchButtonFactory { }).jinit_TouchButtonFactory_0();
}

TouchButtonFactory TouchButtonFactory_getInstance()
{
        return (TouchButtonFactory_jclinit(), TouchButtonFactory_SINGLETON);
}


