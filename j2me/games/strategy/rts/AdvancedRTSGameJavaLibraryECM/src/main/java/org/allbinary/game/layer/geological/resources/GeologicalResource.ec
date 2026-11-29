/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GeologicalResource : JObject
{
public:
   int total;
   int initTotal;
   GeologicalResource jinit_GeologicalResource_1(int initTotal)
   {
      jinit_JObject_0();
      {
        this.initTotal = initTotal;
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        this.setTotal(this.initTotal);
   }
   virtual void add(int value)
   {
        int max;
        max = (Integer_jclinit(), Integer_MAX_VALUE);
        if (this.getTotal() + value > max) {
            this.setTotal(max);
        } else {
            this.setTotal(this.getTotal() + value);
        }
   }
   virtual void remove(int value)
   {
        if (this.getTotal() - value < 0) {
            this.setTotal(0);
        } else {
            this.setTotal(this.getTotal() - value);
        }
   }
   virtual int getTotal()
   {
        return this.total;
   }
   virtual void setTotal(int total)
   {
        this.total = total;
   }
};


void GeologicalResource_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


