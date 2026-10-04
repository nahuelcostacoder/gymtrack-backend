package service;

import com.gymtrack.backend.dto.UsuarioDTO.UsuarioDTO;
import com.gymtrack.backend.mapper.UsuarioMapper;
import com.gymtrack.backend.model.Usuario;
import com.gymtrack.backend.repository.UsuarioRepository;
import com.gymtrack.backend.service.UsuarioService;
import com.gymtrack.backend.service.UsuarioServiceImp;
import lombok.RequiredArgsConstructor;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.when;


//como esto no esta siendo ejecutado dentro del contexto de spring, no tiene inyeccion de dependencias
//usuarioService seria null aca
@ExtendWith(MockitoExtension.class) //asi decimos que esta clase vamos a usar mockito
public class UsuarioServiceTest {

    @Mock
    private UsuarioRepository usuarioRepository;

    @Mock
    private UsuarioMapper usuarioMapper;

    //usuario service necesita tmb un usuarioRepository
    @InjectMocks //le inyectamos al objeto real los mocks
    private UsuarioServiceImp usuarioService;



    @Test
    public void debeBuscarUsuarioPorId(){

        //Arrange
        Usuario usuario = new Usuario();
        usuario.setId(5L);

        UsuarioDTO dtoEsperado = new UsuarioDTO();
        dtoEsperado.setId(5L);

        when(usuarioRepository.findById(5L)).thenReturn(Optional.of(usuario));

        //aca lo que le decimos que cuando el service le pase ESTE usuario al mapper, hace de cuenta que el mapper lo convierte y devuelve dtoEsperado
        when(usuarioMapper.toDto(usuario))
                .thenReturn(dtoEsperado);
        //esto debo ponerlo para que mockito sepa que devuelve el toDTO

        UsuarioDTO dto = usuarioService.buscarPorId(5L);

        assertEquals(5L, dto.getId());
    }
}
