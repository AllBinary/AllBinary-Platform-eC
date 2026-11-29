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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "LogUtil"
import "CommonStrings"
import "CanvasStrings"
import "BufferedImage"
import "Graphics"
import "GroupLayout"

public class ImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CanvasStrings canvasStrings;
   bool isDrawn;
   BufferedImage bufferedImage;

   void jfields_ImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.canvasStrings = CanvasStrings_getInstance();
    this.isDrawn = false;
   }
   ImageJPanel jinit_ImageJPanel_1(BufferedImage bufferedImage)
   {
      jinit_JPanel_0();
      jfields_ImageJPanel();
      {
        this.initComponents();
        this.bufferedImage = bufferedImage;
        this.setSize(this.bufferedImage.getWidth(null), this.bufferedImage.getHeight(null));
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        if (!this.isDrawn) {
            this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.PAINT);
            graphics.drawImage(this.bufferedImage, 0, 0, this.bufferedImage.getWidth(null), this.bufferedImage.getHeight(null), null);
            this.isDrawn = true;
        }
   }
   void initComponents()
   {
        GroupLayout layout;
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 400, (Short_jclinit(), Short_MAX_VALUE)));
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 300, (Short_jclinit(), Short_MAX_VALUE)));
   }
};


void ImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


