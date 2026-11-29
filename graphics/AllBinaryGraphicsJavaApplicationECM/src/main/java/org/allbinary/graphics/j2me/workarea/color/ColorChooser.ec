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
// package org.allbinary.graphics.j2me.workarea.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "JColorChooser"
import "BorderLayout"

public class ColorChooser : JPanel
{
public:
   JColorChooser jColorChooser1;
   ColorChooser jinit_ColorChooser_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   void initComponents()
   {
        this.jColorChooser1 = (JColorChooser { }).jinit_JColorChooser_0();
        this.setLayout((BorderLayout { }).jinit_BorderLayout_0());
        this.add(this.jColorChooser1, BorderLayout_CENTER);
   }
};


void ColorChooser_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


