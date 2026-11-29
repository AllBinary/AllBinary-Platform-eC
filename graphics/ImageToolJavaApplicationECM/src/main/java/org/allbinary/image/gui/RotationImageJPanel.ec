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
import "ImageProcessedVisitor"
import "LogUtil"
import "CommonStrings"
import "ImageStrings"
import "ImageProcessorInput"
import "BufferedImage"
import "ImageArrayRotationUtil"
import "Graphics"
import "JLabel"
import "JButton"
import "JComboBox"
import "JCheckBox"
import "ActionListener"
import "ActionEvent"
import "DefaultComboBoxModel"
import "File"
import "StringMaker"
import "CommonSeps"
import "ImageIO"
import "RenderedImage"
import "IOException"

public class RotationImageJPanel : JPanel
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
   JCheckBox writeOverOriginalJCheckBox;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessedVisitor") || !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_RotationImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageStrings = ImageStrings_getInstance();
   }
   RotationImageJPanel jinit_RotationImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      {
        jinit_JPanel_0();
        jfields_RotationImageJPanel();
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
        GroupLayout jPanel1Layout;
        GroupLayout jPanel2Layout;
        GroupLayout jPanel3Layout;
        GroupLayout layout;
        this.jPanel1 = null /* Java anonymous class of JPanel: not converted */;
        this.jPanel2 = (JPanel { }).jinit_JPanel_0();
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
        this.generateJButton.setText(JR_lit("Generate"));
        this.generateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.totalAngleJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(4, this.commonStrings.UP, this.commonStrings.DOWN, JR_lit("-90"), JR_lit("90")))));
        this.totalAngleJComboBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel3.setText(JR_lit("Total Angle:"));
        this.writeOverOriginalJCheckBox.setText(JR_lit("Write Over Original"));
        jPanel2Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(this.jLabel1).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.jLabel3).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.totalAngleJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJCheckBox).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.jLabel1).add(this.generateJButton).add(this.totalAngleJComboBox, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(this.jLabel3).add(this.writeOverOriginalJCheckBox)));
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
   virtual void visit(BufferedImage generatedBufferedImage, JString name, int index)
   {
      StringMaker jtemp40;
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
      StringMaker jtemp44;
      CommonSeps jtemp45;
        File file;
        bool isWritten;
        this.result = generatedBufferedImage;
        
        this.getParent().repaint();
        file = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            JString filePath;
            int extensionIndex;
            filePath = file.getAbsolutePath();
            extensionIndex = filePath.indexOf_1(this.imageStrings.PNG_EXTENSION);
            jtemp45 = CommonSeps_getInstance();
            jtemp44 = (StringMaker { }).jinit_StringMaker_0();
            jtemp43 = jtemp44.append(filePath.substring_2(0, extensionIndex));
            jtemp42 = jtemp43.append(jtemp45.UNDERSCORE);
            jtemp41 = jtemp42.append(name);
            jtemp40 = jtemp41.append(this.imageStrings.PNG_EXTENSION);
            filePath = jtemp40.toString();
            file = (File { }).jinit_File_1(filePath);
        }
        isWritten = ImageIO_write(((RenderedImage)(this.result)), this.imageStrings.PNG, file);
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("File: ")), JR_ofObject(file))), JR_ofString(JR_lit(" Wrote: ")))), JR_ofBool(isWritten)), this, this.commonStrings.RUN);
   }
};


void RotationImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


