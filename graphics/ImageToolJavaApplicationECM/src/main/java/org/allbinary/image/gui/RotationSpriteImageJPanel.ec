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
import "ImageProcessorInputCompositeInterface"
import "LogUtil"
import "CommonStrings"
import "ImageStrings"
import "ImageProcessorInput"
import "BufferedImage"
import "ImageJ2SERotationUtil"
import "File"
import "StringMaker"
import "CommonSeps"
import "ImageIO"
import "RenderedImage"
import "Graphics"
import "JComboBox"
import "JLabel"
import "JButton"
import "JCheckBox"
import "DefaultComboBoxModel"
import "CommonPhoneStrings"
import "ActionListener"
import "ActionEvent"

public class RotationSpriteImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageStrings imageStrings;
   ImageProcessorInput imageProcessorInput;
   BufferedImage result;
   JButton generateJButton;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JPanel jPanel1;
   JPanel jPanel2;
   JPanel jPanel3;
   JComboBox totalAngleJComboBox;
   JComboBox totalFramesJComboBox;
   JCheckBox writeOverOriginalJCheckBox;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_RotationSpriteImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageStrings = ImageStrings_getInstance();
   }
   RotationSpriteImageJPanel jinit_RotationSpriteImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      {
        jinit_JPanel_0();
        jfields_RotationSpriteImageJPanel();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
      }
      return this;
   }
   virtual void process()
   {
      Thread jtemp1;
        jtemp1 = null /* Java anonymous class of Thread: not converted */;
        jtemp1.start();
   }
   void initComponents()
   {
      CommonPhoneStrings jtemp13;
      CommonPhoneStrings jtemp14;
        GroupLayout jPanel1Layout;
        GroupLayout jPanel2Layout;
        GroupLayout jPanel3Layout;
        GroupLayout layout;
        this.jPanel1 = null /* Java anonymous class of JPanel: not converted */;
        this.jPanel2 = (JPanel { }).jinit_JPanel_0();
        this.totalFramesJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.generateJButton = (JButton { }).jinit_JButton_0();
        this.totalAngleJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.writeOverOriginalJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.jPanel3 = (JPanel { }).jinit_JPanel_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(0, 436, (Short_jclinit(), Short_MAX_VALUE)));
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(0, 227, (Short_jclinit(), Short_MAX_VALUE)));
        jtemp13 = CommonPhoneStrings_getInstance();
        jtemp14 = CommonPhoneStrings_getInstance();
        this.totalFramesJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(5, jtemp13.FOUR, jtemp14.NINE, JR_lit("18"), JR_lit("20"), JR_lit("36")))));
        this.jLabel1.setText(JR_lit("Total Frames:"));
        this.generateJButton.setText(JR_lit("Generate"));
        this.generateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.totalAngleJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(2, JR_lit("360"), JR_lit("90")))));
        this.totalAngleJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel3.setText(JR_lit("Total Angle:"));
        this.writeOverOriginalJCheckBox.setText(JR_lit("Write Over Original"));
        jPanel2Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(this.jLabel1).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.totalFramesJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.jLabel3).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.totalAngleJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.jLabel1).add(this.totalFramesJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.generateJButton).add(this.totalAngleJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.jLabel3).add(this.writeOverOriginalJCheckBox)));
        this.jLabel2.setText(JR_lit("Results:"));
        jPanel3Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        
        
        
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(377, (Short_jclinit(), Short_MAX_VALUE))));
        
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(org_jdesktop.layout.GroupLayout.TRAILING, this.jPanel2, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).add(layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addContainerGap()).add(this.jPanel1, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)));
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.UNRELATED).add(this.jPanel3, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
   }
   void generateJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
   void totalAngleJComboBoxActionPerformed(ActionEvent evt)
   {
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
   }
};


void RotationSpriteImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


