package co.sena.miprimeraapp;

import android.os.Bundle;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

/**
 * Actividad principal de la primera aplicación.
 * Muestra un mensaje de bienvenida y, al pulsar el botón, cuenta las pulsaciones
 * y muestra un aviso emergente (Toast).
 */
public class MainActivity extends AppCompatActivity {

    /** Cantidad de veces que se ha pulsado el botón. */
    private int pulsaciones = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // Asocia esta actividad con su diseño (res/layout/activity_main.xml).
        setContentView(R.layout.activity_main);

        TextView textoMensaje = findViewById(R.id.textoMensaje);
        Button botonSaludar = findViewById(R.id.botonSaludar);

        // Evento: cuando el usuario toca el botón.
        botonSaludar.setOnClickListener(vista -> {
            pulsaciones++;
            textoMensaje.setText(getString(R.string.mensaje_pulsaciones, pulsaciones));
            Toast.makeText(this, R.string.aviso_saludo, Toast.LENGTH_SHORT).show();
        });
    }
}
