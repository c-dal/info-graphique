#ifdef GL_ES
precision mediump float;
precision mediump int;
#endif


uniform sampler2D texture;

uniform vec2 texOffset;

varying vec4 vertTexCoord;
varying vec4 vertColor;
varying vec4 vertPosition;

void main() {
  int discr = int((vertPosition.z + 5.) / 10.);

  if(mod(vertPosition.z, 2) < 0.1) {
    // On dessine les lignes de niveau
    gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(0.,0.,0.,1.);
    if (vertPosition.z <= -199){
      // On modifie la couleur du lit de rivière
      gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(3.,3.,3.,1.);
	}

  } else {
      gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(0.,1.5,0.,1.);
    
      // On crée de la neige :
      if (vertPosition.z > -190 && vertPosition.z <= -186){
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(3.,3.5,3.,1.);
      } else if (vertPosition.z > -186 && vertPosition.z <= -183){
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(10.,10.5,9.,1.);
      } else if (vertPosition.z > -183){
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(50.,50.,50.,1.);
      }
    
      // On dessine la rivière dans la vallée
      if (vertPosition.z <= -200){
        // On modifie la couleur du lit de rivière
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(3.,3.,3.,1.);
      }
      if (vertPosition.z <= -200.1){
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(0.,5.,10.,1.);
      }
      
      // On met la ville en évidence
      if (vertPosition.x >= 0 && vertPosition.x <= 40 && vertPosition.y >= 70 && vertPosition.y <= 150 && vertPosition.z <= -199){
        gl_FragColor = texture2D(texture, vertTexCoord.st) * vertColor * vec4(5.0,5.0,5.0,1.);
      }
  }

}
