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
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageUnifierCell"

public class ImageUnifierProperties : JObject
{
public:
   Integer rows;
   Integer columns;
   ImageUnifierCell imageUnifierCell;
   ImageUnifierProperties jinit_ImageUnifierProperties_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int getWidth()
   {
      Integer jtemp1;
      Integer jtemp2;
      ImageUnifierCell jtemp3;
        jtemp3 = this.getImageUnifierCell();
        jtemp1 = this.getColumns();
        jtemp2 = jtemp3.getWidth();
        return jtemp1.intValue() * jtemp2.intValue();
   }
   virtual int getHeight()
   {
      Integer jtemp4;
      Integer jtemp5;
      ImageUnifierCell jtemp6;
        jtemp6 = this.getImageUnifierCell();
        jtemp4 = this.getRows();
        jtemp5 = jtemp6.getHeight();
        return jtemp4.intValue() * jtemp5.intValue();
   }
   virtual Integer getRows()
   {
        return this.rows;
   }
   virtual void setRows(Integer rows)
   {
        this.rows = rows;
   }
   virtual Integer getColumns()
   {
        return this.columns;
   }
   virtual void setColumns(Integer columns)
   {
        this.columns = columns;
   }
   virtual ImageUnifierCell getImageUnifierCell()
   {
        return this.imageUnifierCell;
   }
   virtual void setImageUnifierCell(ImageUnifierCell imageUnifierCell)
   {
        this.imageUnifierCell = imageUnifierCell;
   }
};


void ImageUnifierProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


