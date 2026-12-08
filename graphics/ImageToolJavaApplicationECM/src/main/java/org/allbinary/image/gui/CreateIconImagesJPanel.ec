/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "ImageProcessorInputCompositeInterface"
import "LogUtil"
import "CommonStrings"
import "ImageProcessorInput"
import "Raster"
import "ImageUtil"
import "StringMaker"
import "File"
import "BasicArrayListD"
import "BasicArrayList"
import "BufferedImage"
import "ImagePersistanceUtil"
import "CanvasStrings"
import "AbFile"
import "JButton"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"

public class CreateIconImagesJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageProcessorInput imageProcessorInput;
   JButton aboveJButton;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_CreateIconImagesJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   CreateIconImagesJPanel jinit_CreateIconImagesJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      BufferedImage jtemp1;
      {
        JString * numberStringArray;
        Raster araster;
        jinit_JPanel_0();
        jfields_CreateIconImagesJPanel();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        numberStringArray = ((JString *) JR_newArray(sizeof(JString), 101));
        numberStringArray[0] = JR_ofInt(-1);
        { int index; for (index = 1; index < 100; index++) {
            numberStringArray[index] = JR_ofInt(index);
        } }
        jtemp1 = this.imageProcessorInput.getBufferedImageArray()[0];
        araster = jtemp1.getAlphaRaster();
        if (araster == null) {
            JR_println(JR_ofString(JR_lit("there is no Alpha channel!!!!!!!!!")));
        } else {
            JR_println(JR_ofString(JR_lit("Alpha channel found !")));
        }
      }
      return this;
   }
   virtual void process()
   {
      Thread jtemp2;
        jtemp2 = null /* Java anonymous class of Thread: not converted */;
        jtemp2.start();
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
   }
   void initComponents()
   {
        GroupLayout layout;
        this.aboveJButton = (JButton { }).jinit_JButton_0();
        this.aboveJButton.setText(JR_lit("Process"));
        this.aboveJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.aboveJButton).addGap(0, 335, Short_MAX_VALUE)));
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.aboveJButton).addContainerGap(286, Short_MAX_VALUE)));
   }
   void aboveJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
};


void CreateIconImagesJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


