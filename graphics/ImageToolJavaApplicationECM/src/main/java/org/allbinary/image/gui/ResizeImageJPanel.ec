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
import "DefaultComboBoxModel"
import "Raster"
import "ImageUtil"
import "File"
import "BufferedImage"
import "ImagePersistanceUtil"
import "FileWrapperUtil"
import "JLabel"
import "JComboBox"
import "JButton"
import "JTextField"
import "ActionListener"
import "ActionEvent"
import "Dimension"
import "GroupLayout"
import "LayoutStyle"

public class ResizeImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageProcessorInput imageProcessorInput;
   JButton aboveJButton;
   JButton adjustFor16AboveJButton;
   JButton adjustFor16BelowJButton;
   JTextField floatPercentJTextField;
   JComboBox jComboBox1;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JTextField jTextField1;
   JTextField jTextField2;
   JButton updateJButton;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_ResizeImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ResizeImageJPanel jinit_ResizeImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      BufferedImage jtemp1;
      {
        JString * numberStringArray;
        Raster araster;
        jinit_JPanel_0();
        jfields_ResizeImageJPanel();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
        numberStringArray = ((JString *) JR_newArray(sizeof(JString), 101));
        numberStringArray[0] = JR_ofInt(-1);
        { int index; for (index = 1; index < 100; index++) {
            numberStringArray[index] = JR_ofInt(index);
        } }
        this.jComboBox1.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1((void *)(numberStringArray)));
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
   virtual void update()
   {
      Thread jtemp5;
        jtemp5 = null /* Java anonymous class of Thread: not converted */;
        jtemp5.start();
   }
   virtual void updateFor16Above()
   {
      Thread jtemp8;
        jtemp8 = null /* Java anonymous class of Thread: not converted */;
        jtemp8.start();
   }
   virtual void updateFor16Below()
   {
      Thread jtemp11;
        jtemp11 = null /* Java anonymous class of Thread: not converted */;
        jtemp11.start();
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
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.jComboBox1 = (JComboBox { }).jinit_JComboBox_0();
        this.aboveJButton = (JButton { }).jinit_JButton_0();
        this.jTextField1 = (JTextField { }).jinit_JTextField_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.jTextField2 = (JTextField { }).jinit_JTextField_0();
        this.updateJButton = (JButton { }).jinit_JButton_0();
        this.floatPercentJTextField = (JTextField { }).jinit_JTextField_0();
        this.adjustFor16AboveJButton = (JButton { }).jinit_JButton_0();
        this.adjustFor16BelowJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1.setText(JR_lit("Percent:"));
        this.jComboBox1.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1((void *)(((JString *) JR_arrayOfRef(4, JR_lit("Item 1"), JR_lit("Item 2"), JR_lit("Item 3"), JR_lit("Item 4"))))));
        this.aboveJButton.setText(JR_lit("Process"));
        this.aboveJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel2.setText(JR_lit("Width:"));
        this.jLabel3.setText(JR_lit("Height:"));
        this.updateJButton.setText(JR_lit("Update"));
        this.updateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.floatPercentJTextField.setText(JR_lit("-1.000000"));
        this.floatPercentJTextField.setMinimumSize((Dimension { }).jinit_Dimension_2(120, 22));
        this.adjustFor16AboveJButton.setText(JR_lit("Adjust for 16 Above"));
        this.adjustFor16AboveJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.adjustFor16BelowJButton.setText(JR_lit("Adjust for 16 Below"));
        this.adjustFor16BelowJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.jLabel3)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addComponent(this.jComboBox1, 0, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addComponent(this.jTextField1).addComponent(this.jTextField2)).addPreferredGap(LayoutStyle_ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.floatPercentJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.adjustFor16AboveJButton).addComponent(this.adjustFor16BelowJButton)).addContainerGap(GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE)).addGroup(layout.createSequentialGroup().addComponent(this.updateJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.aboveJButton).addGap(0, 250, Short_MAX_VALUE)));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.jComboBox1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.floatPercentJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jTextField1, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.jLabel2).addComponent(this.adjustFor16AboveJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.jTextField2, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.adjustFor16BelowJButton)).addGap(18, 18, 18).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.aboveJButton).addComponent(this.updateJButton)).addContainerGap(175, Short_MAX_VALUE)));
   }
   void aboveJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
   void updateJButtonActionPerformed(ActionEvent evt)
   {
        this.update();
   }
   void adjustFor16AboveJButtonActionPerformed(ActionEvent evt)
   {
        this.updateFor16Above();
   }
   void adjustFor16BelowJButtonActionPerformed(ActionEvent evt)
   {
        this.updateFor16Below();
   }
};


void ResizeImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


